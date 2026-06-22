import 'package:dio/dio.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/network/dio_client.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:latlong2/latlong.dart';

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
    required LatLng start,
    required LatLng end,
    required RouteOptions options,
    CancelToken? cancelToken,
  }) async {
    try {
      _logger.d('Requesting route from OSRM: $start -> $end');

      final response = await _dioClient.dio.get(
        '$_baseUrl/route/v1/${options.profileString}',
        queryParameters: {
          'start': '${start.longitude},${start.latitude}',
          'end': '${end.longitude},${end.latitude}',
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
          duration: RouteDuration(seconds: (distance * 3600 / 50).round()), // Assume 50 km/h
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
    final duration = (route['duration'] as double).toInt();
    final distance = (route['distance'] as double).toInt();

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
      profile: options.profile,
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
    final lat = location?[1] as double? ?? 0.0;
    final lon = location?[0] as double? ?? 0.0;

    return NavigationInstruction(
      action: action,
      distance: (step['distance'] as double?) ?? 0.0 / 1000,
      duration: RouteDuration.seconds(value: (step['duration'] as double?) ?? 0.0 .toInt()),
      position: LatLng(lat, lon),
      streetName: step['name'] as String? ?? '',
      stepIndex: step['intersections']?.length ?? 0,
    );
  }

  /// Decode polyline string to list of LatLng points
  List<LatLng> _decodePolyline(String encoded) {
    final points = <LatLng>[];
    int index = 0;
    int lat = 0;
    int lng = 0;

    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng((lat / 1E5).toDouble(), (lng / 1E5).toDouble()));
    }

    return points;
  }

  /// Calculate bearing between two points
  double _calculateBearing(LatLng start, LatLng end) {
    final lat1 = start.latitude * pi / 180;
    final lat2 = end.latitude * pi / 180;
    final deltaLon = (end.longitude - start.longitude) * pi / 180;

    final y = sin(deltaLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLon);

    final bearing = atan2(y, x);
    return (bearing * 180 / pi + 360) % 360;
  }

  /// Calculate distance between two points in kilometers
  double _calculateDistance(LatLng start, LatLng end) {
    const Distance distance = Distance();
    return distance.as(LengthUnit.Kilometer, start, end);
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
