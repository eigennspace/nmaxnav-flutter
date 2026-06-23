import 'dart:math';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/network/dio_client.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:latlong2/latlong.dart' as lat;

/// Remote data source for navigation using OSRM API.
class NavigationRemoteDataSource {
  final DioClient _dioClient;
  final String _baseUrl;
  final Logger _logger;

  NavigationRemoteDataSource({
    required DioClient dioClient,
    required String baseUrl,
    required Logger logger,
  })  : _dioClient = dioClient,
        _baseUrl = baseUrl,
        _logger = logger;

  /// Calculate route using OSRM API
  Future<Route> calculateRoute({
    required lat.LatLng start,
    required lat.LatLng end,
    required RouteOptions options,
    CancelToken? cancelToken,
  }) async {
    try {
      _logger.d('Requesting route from OSRM: $start -> $end');

      // Validate coordinates
      if (!_isValidCoordinate(start) || !_isValidCoordinate(end)) {
        throw ValidationException('Invalid coordinates provided');
      }

      // Check if route distance is reasonable (max 5000km for OSRM public server)
      final distance = _calculateDistance(start, end);
      if (distance > 5000) {
        throw ValidationException('Route distance too long. Maximum supported distance is 5000km.');
      }

      // OSRM API format: /route/v1/{profile}/{start_lon},{start_lat};{end_lon},{end_lat}
      final url = '$_baseUrl/route/v1/${options.profileString}'
          '/${start.longitude},${start.latitude};${end.longitude},${end.latitude}';

      _logger.d('OSRM URL: $url');

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {
          'overview': options.overview,
          'geometries': 'polyline',
          'steps': options.includeSteps ? true : false,
          'alternatives': options.alternativeRoutes ? true : false,
          'continue_straight': options.alternativeRoutes ? false : true,
        },
        cancelToken: cancelToken,
      );

      if (response.statusCode == 200) {
        return _parseRouteResponse(response.data, options);
      } else {
        throw ServerException('Failed to get route: ${response.statusCode}');
      }

    } on DioException catch (e) {
      _logger.e('OSRM API error: ${e.message}');
      if (e.type == DioExceptionType.cancel) {
        rethrow;
      }
      if (e.type == DioExceptionType.badResponse) {
        if (e.response?.statusCode == 400) {
          throw ServerException('Route cannot be calculated. The destination may be unreachable by car, or the route crosses areas where road data is unavailable. Try a different destination or ensure both locations are accessible by road.');
        }
        if (e.response?.statusCode == 404) {
          throw ServerException('Route not found. Please check your destination and try again.');
        }
      }
      throw ServerException('Route request failed: ${e.message}');
    } catch (error) {
      _logger.e('Route calculation error: $error');
      throw ServerException('Route calculation failed: ${error.toString()}');
    }
  }

  /// Decode polyline to navigation instructions
  Future<List<NavigationInstruction>> decodePolyline(String encodedPolyline) async {
    try {
      final points = _decodePolyline(encodedPolyline);
      final instructions = <NavigationInstruction>[];

      // Generate basic instructions from points
      for (int i = 0; i < points.length - 1; i++) {
        final current = points[i];
        final next = points[i + 1];

        final bearing = _calculateBearing(current, next);
        final distance = _calculateDistance(current, next);

        String action;
        if (i == 0) {
          action = 'Head out';
        } else if (i == points.length - 2) {
          action = 'Arrive at destination';
        } else {
          action = _getInstructionFromBearing(bearing);
        }

        instructions.add(NavigationInstruction(
          action: action,
          distance: distance,
          duration: RouteDuration.seconds(value: (distance * 3600 / 50).round()), // Assume 50 km/h
          position: current,
          stepIndex: i,
        ));
      }

      return instructions;

    } catch (error) {
      _logger.e('Polyline decoding error: $error');
      throw ParsingException('Failed to decode polyline: ${error.toString()}');
    }
  }

  /// Parse OSRM response to Route object
  Route _parseRouteResponse(Map<String, dynamic> data, RouteOptions options) {
    final routes = data['routes'] as List;
    if (routes.isEmpty) {
      throw ServerException('No routes found');
    }

    final route = routes.first;
    final geometry = route['geometry'] as String;

    // Handle both int and double types from OSRM response
    final durationValue = route['duration'];
    final distanceValue = route['distance'];
    final duration = durationValue is int ? durationValue : (durationValue as double).toInt();
    final distance = distanceValue is int ? distanceValue : (distanceValue as double).toInt();

    // Parse instructions if available
    final instructions = <NavigationInstruction>[];
    if (route.containsKey('legs')) {
      final legs = route['legs'] as List;
      for (var leg in legs) {
        if (leg.containsKey('steps')) {
          final steps = leg['steps'] as List;
          for (var step in steps) {
            instructions.add(_parseStep(step));
          }
        }
      }
    }

    // Extract start and end coordinates from geometry
    final points = _decodePolyline(geometry);
    if (points.isEmpty) {
      throw ServerException('Invalid route geometry');
    }

    return Route(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      startPoint: points.first,
      endPoint: points.last,
      polyline: geometry,
      distance: Distance.meters(value: distance),
      duration: RouteDuration.seconds(value: duration),
      instructions: instructions,
      profile: options.profile.name,
      createdAt: DateTime.now(),
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
    );
  }

  /// Parse a single step from OSRM response
  NavigationInstruction _parseStep(Map<String, dynamic> step) {
    final maneuver = step['maneuver'] as Map<String, dynamic>? ?? {};
    final instruction = maneuver['type'] as String? ?? '';
    final modifier = maneuver['modifier'] as String? ?? '';

    String action = instruction;
    if (modifier.isNotEmpty) {
      action = '$instruction $modifier'.trim();
    }

    final location = maneuver['location'] as List?;
    final latitude = location?[1] as double? ?? 0.0;
    final longitude = location?[0] as double? ?? 0.0;

    // Handle both int and double types from OSRM response
    final distanceValue = step['distance'];
    final durationValue = step['duration'];

    final distanceInKm = (distanceValue is int ? distanceValue.toDouble() : (distanceValue as double? ?? 0.0)) / 1000;
    final durationInSeconds = (durationValue is int ? durationValue : (durationValue as double? ?? 0.0).toInt());

    return NavigationInstruction(
      action: action,
      distance: distanceInKm,
      duration: RouteDuration.seconds(value: durationInSeconds),
      position: lat.LatLng(latitude, longitude),
      streetName: step['name'] as String? ?? '',
      stepIndex: step['intersections']?.length ?? 0,
    );
  }

  /// Decode polyline string to list of LatLng points
  List<lat.LatLng> _decodePolyline(String encoded) {
    final points = <lat.LatLng>[];
    int index = 0;
    int latVal = 0;
    int lngVal = 0;

    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      latVal += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lngVal += dlng;

      points.add(lat.LatLng((latVal / 1E5).toDouble(), (lngVal / 1E5).toDouble()));
    }

    return points;
  }

  /// Calculate bearing between two points
  double _calculateBearing(lat.LatLng start, lat.LatLng end) {
    final lat1 = start.latitude * pi / 180;
    final lat2 = end.latitude * pi / 180;
    final deltaLon = (end.longitude - start.longitude) * pi / 180;

    final y = sin(deltaLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLon);

    final bearing = atan2(y, x);
    return (bearing * 180 / pi + 360) % 360;
  }

  /// Calculate distance between two points in kilometers
  double _calculateDistance(lat.LatLng start, lat.LatLng end) {
    const lat.Distance distance = lat.Distance();
    return distance.as(lat.LengthUnit.Kilometer, start, end);
  }

  /// Validate coordinate is within valid range
  bool _isValidCoordinate(lat.LatLng coord) {
    return coord.latitude >= -90 && coord.latitude <= 90 &&
           coord.longitude >= -180 && coord.longitude <= 180;
  }

  /// Get instruction text from bearing
  String _getInstructionFromBearing(double bearing) {
    if (bearing >= 337.5 || bearing < 22.5) {
      return 'Continue north';
    } else if (bearing >= 22.5 && bearing < 67.5) {
      return 'Turn northeast';
    } else if (bearing >= 67.5 && bearing < 112.5) {
      return 'Turn east';
    } else if (bearing >= 112.5 && bearing < 157.5) {
      return 'Turn southeast';
    } else if (bearing >= 157.5 && bearing < 202.5) {
      return 'Turn south';
    } else if (bearing >= 202.5 && bearing < 247.5) {
      return 'Turn southwest';
    } else if (bearing >= 247.5 && bearing < 292.5) {
      return 'Turn west';
    } else {
      return 'Turn northwest';
    }
  }
}
