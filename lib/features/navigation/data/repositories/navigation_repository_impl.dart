import 'dart:math';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/network/dio_client.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/navigation/data/datasources/navigation_local_datasource.dart';
import 'package:nmaxnav_flutter/features/navigation/data/datasources/navigation_remote_datasource.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/repositories/navigation_repository.dart';
import 'package:latlong2/latlong.dart' as lat;
import 'package:crypto/crypto.dart';
import 'dart:convert';

/// Implementation of navigation repository.
/// Handles route calculation, caching, and navigation instructions.
class NavigationRepositoryImpl implements NavigationRepository {
  final NavigationRemoteDataSource _remoteDataSource;
  final NavigationLocalDataSource _localDataSource;
  final DioClient _dioClient;
  final Logger _logger;

  final _cancelTokens = <String, CancelToken>{};

  NavigationRepositoryImpl({
    required NavigationRemoteDataSource remoteDataSource,
    required NavigationLocalDataSource localDataSource,
    required DioClient dioClient,
    required Logger logger,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _dioClient = dioClient,
        _logger = logger;

  @override
  Future<Result<Route>> calculateRoute({
    required lat.LatLng start,
    required lat.LatLng end,
    RouteOptions? options,
  }) async {
    try {
      _logger.i('Calculating route from $start to $end');

      // Generate route ID for caching
      final routeId = _generateRouteId(start, end, options);

      // Check cache first
      final cached = await getCachedRoute(routeId);
      if (cached.isSuccess() && cached.dataOrNull != null) {
        _logger.i('Using cached route');
        return Success(cached.dataOrNull!);
      }

      // Calculate route remotely
      final cancelToken = CancelToken();
      _cancelTokens[routeId] = cancelToken;

      final route = await _remoteDataSource.calculateRoute(
        start: start,
        end: end,
        options: options ?? const RouteOptions(),
        cancelToken: cancelToken,
      );

      // Cache the route
      await cacheRoute(route);

      _logger.i('Route calculated: ${route.distance.formatted()} in ${route.duration.formatted()}');
      return Success(route);

    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        _logger.i('Route calculation cancelled');
        return Result.failure(const CacheFailure('Route calculation cancelled'));
      }
      _logger.e('Route calculation failed: $e');
      return Result.failure(exceptionToFailure(e));
    } catch (error) {
      _logger.e('Route calculation failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<List<Route>>> calculateAlternativeRoutes({
    required lat.LatLng start,
    required lat.LatLng end,
    int maxAlternatives = 3,
    RouteOptions? options,
  }) async {
    try {
      _logger.i('Calculating $maxAlternatives alternative routes');

      final routes = <Route>[];

      // Calculate main route
      final mainRouteResult = await calculateRoute(
        start: start,
        end: end,
        options: options,
      );

      if (mainRouteResult.isFailure()) {
        return Result.failure(mainRouteResult.failureOrNull!);
      }

      routes.add(mainRouteResult.dataOrNull!);

      // Calculate alternatives with different profiles
      final profiles = [RouteProfile.driving];

      // Try different alternatives
      for (int i = 0; i < maxAlternatives - 1 && i < profiles.length; i++) {
        final altOptions = RouteOptions(
          profile: profiles[i],
          alternativeRoutes: true,
          includeSteps: true,
        );

        final altRouteResult = await calculateRoute(
          start: start,
          end: end,
          options: altOptions,
        );

        if (altRouteResult.isSuccess() && altRouteResult.dataOrNull != null) {
          routes.add(altRouteResult.dataOrNull!);
        }
      }

      _logger.i('Found ${routes.length} alternative routes');
      return Success(routes);

    } catch (error) {
      _logger.e('Alternative routes calculation failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<Route?>> getCachedRoute(String routeId) async {
    try {
      final route = await _localDataSource.getCachedRoute(routeId);

      if (route == null) {
        return const Success(null);
      }

      if (route.isExpired) {
        _logger.d('Cached route expired: $routeId');
        await _localDataSource.deleteCachedRoute(routeId);
        return const Success(null);
      }

      await _localDataSource.incrementRouteAccessCount(routeId);
      _logger.d('Using cached route: $routeId');

      return Success(route);

    } catch (error) {
      _logger.e('Cache retrieval failed: $error');
      return const Success(null);
    }
  }

  @override
  Future<Result<void>> cacheRoute(Route route) async {
    try {
      await _localDataSource.cacheRoute(route);
      _logger.d('Route cached: ${route.id}');
      return const Success(null);

    } catch (error) {
      _logger.e('Route caching failed: $error');
      return Result.failure(CacheFailure('Failed to cache route: ${error.toString()}'));
    }
  }

  @override
  Future<Result<void>> clearExpiredRoutes() async {
    try {
      await _localDataSource.clearExpiredRoutes();
      _logger.i('Expired routes cleared');
      return const Success(null);

    } catch (error) {
      _logger.e('Failed to clear expired routes: $error');
      return Result.failure(CacheFailure('Failed to clear expired routes'));
    }
  }

  @override
  Future<Result<List<NavigationInstruction>>> decodeInstructions(
    String encodedPolyline,
  ) async {
    try {
      final instructions = await _remoteDataSource.decodePolyline(encodedPolyline);
      return Success(instructions);

    } catch (error) {
      _logger.e('Instruction decoding failed: $error');
      return Result.failure(ParsingFailure('Failed to decode instructions'));
    }
  }

  @override
  Future<Result<lat.LatLng>> findNearestPointOnRoute({
    required Route route,
    required lat.LatLng point,
    double tolerance = 0.0001,
  }) async {
    try {
      final points = route.decodePolyline(route.polyline);
      lat.LatLng nearestPoint = points.first;
      double minDistance = _calculateDistance(point, nearestPoint);

      for (final routePoint in points) {
        final distance = _calculateDistance(point, routePoint);
        if (distance < minDistance) {
          minDistance = distance;
          nearestPoint = routePoint;
        }
      }

      if (minDistance > tolerance) {
        return Result.failure(ValidationFailure('Point is too far from route'));
      }

      return Success(nearestPoint);

    } catch (error) {
      _logger.e('Find nearest point failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<double>> calculateRemainingDistance({
    required Route route,
    required lat.LatLng currentPosition,
  }) async {
    try {
      final nearestPointResult = await findNearestPointOnRoute(
        route: route,
        point: currentPosition,
      );

      if (nearestPointResult.isFailure()) {
        return Result.failure(nearestPointResult.failureOrNull!);
      }

      final nearestPoint = nearestPointResult.dataOrNull!;
      final points = route.decodePolyline(route.polyline);

      // Find index of nearest point
      final nearestIndex = points.indexWhere(
        (p) => p.latitude == nearestPoint.latitude && p.longitude == nearestPoint.longitude,
      );

      if (nearestIndex == -1) {
        return Result.failure(const ValidationFailure('Point not found on route'));
      }

      // Calculate distance from nearest point to end
      double remainingDistance = 0.0;
      for (int i = nearestIndex; i < points.length - 1; i++) {
        remainingDistance += _calculateDistance(points[i], points[i + 1]);
      }

      return Success(remainingDistance);

    } catch (error) {
      _logger.e('Remaining distance calculation failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<Duration>> calculateETA({
    required double remainingDistance,
    required double currentSpeed,
  }) async {
    try {
      if (currentSpeed <= 0) {
        return Result.failure(const ValidationFailure('Invalid speed value'));
      }

      final remainingSeconds = (remainingDistance * 1000) / currentSpeed;
      return Success(Duration(seconds: remainingSeconds.round()));

    } catch (error) {
      _logger.e('ETA calculation failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<bool>> isOnRoute({
    required Route route,
    required lat.LatLng position,
    double tolerance = 0.0001,
  }) async {
    try {
      final nearestPointResult = await findNearestPointOnRoute(
        route: route,
        point: position,
        tolerance: tolerance,
      );

      return Success(nearestPointResult.isSuccess());

    } catch (error) {
      _logger.e('Route position check failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<NavigationInstruction?>> getCurrentInstruction({
    required Route route,
    required lat.LatLng currentPosition,
  }) async {
    try {
      final nearestPointResult = await findNearestPointOnRoute(
        route: route,
        point: currentPosition,
      );

      if (nearestPointResult.isFailure()) {
        return Result.failure(nearestPointResult.failureOrNull!);
      }

      final nearestPoint = nearestPointResult.dataOrNull!;
      final points = route.decodePolyline(route.polyline);

      // Find index of nearest point
      final nearestIndex = points.indexWhere(
        (p) => p.latitude == nearestPoint.latitude && p.longitude == nearestPoint.longitude,
      );

      if (nearestIndex == -1 || route.instructions.isEmpty) {
        return const Success(null);
      }

      // Find current instruction based on position
      for (final instruction in route.instructions) {
        final instructionIndex = route.instructions.indexOf(instruction);
        if (instructionIndex >= route.instructions.length - 1) {
          // Last instruction
          return Success(instruction);
        }

        final nextInstruction = route.instructions[instructionIndex + 1];
        final distanceToNext = _calculateDistance(
          currentPosition,
          nextInstruction.position,
        );

        // If we're close to next instruction, return that one
        if (distanceToNext < 0.050) { // 50 meters threshold
          return Success(nextInstruction);
        }
      }

      // Return first instruction as default
      return Success(route.instructions.first);

    } catch (error) {
      _logger.e('Current instruction detection failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<Route>> updateRouteWithTraffic(Route route) async {
    try {
      // Traffic integration would go here
      // For now, just return the original route
      _logger.d('Traffic updates not implemented, returning original route');
      return Success(route);

    } catch (error) {
      _logger.e('Traffic update failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> cancelCalculation() async {
    try {
      for (final cancelToken in _cancelTokens.values) {
        cancelToken.cancel('Route calculation cancelled by user');
      }
      _cancelTokens.clear();

      _logger.i('Route calculation cancelled');
      return const Success(null);

    } catch (error) {
      _logger.e('Cancel failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<RouteStats>> getRouteStats({
    required lat.LatLng start,
    required lat.LatLng end,
  }) async {
    try {
      final routeResult = await calculateRoute(
        start: start,
        end: end,
      );

      if (routeResult.isFailure()) {
        return Result.failure(routeResult.failureOrNull!);
      }

      final route = routeResult.dataOrNull!;

      // Calculate statistics
      final stats = RouteStats(
        averageSpeed: _calculateAverageSpeed(route),
        estimatedTime: route.duration.duration,
        estimatedDistance: route.distance.inKilometers,
        roadTypes: _extractRoadTypes(route),
        trafficLightCount: _estimateTrafficLights(route),
        turnCount: route.instructions.length,
        elevationGain: _estimateElevationGain(route),
        elevationLoss: _estimateElevationLoss(route),
      );

      return Success(stats);

    } catch (error) {
      _logger.e('Route stats calculation failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  // Helper methods

  String _generateRouteId(lat.LatLng start, lat.LatLng end, RouteOptions? options) {
    final data = '${start.latitude},${start.longitude}-'
                '${end.latitude},${end.longitude}-'
                '${options?.profileString ?? 'driving'}';

    final bytes = utf8.encode(data);
    final hash = sha256.convert(bytes);
    return hash.toString().substring(0, 16);
  }

  double _calculateDistance(lat.LatLng point1, lat.LatLng point2) {
    const lat.Distance distance = lat.Distance();
    return distance.as(lat.LengthUnit.Kilometer, point1, point2);
  }

  double _calculateAverageSpeed(Route route) {
    if (route.duration == Duration.zero) return 0.0;
    final hours = route.duration.inSeconds / 3600;
    return route.distance.inKilometers / hours;
  }

  List<String> _extractRoadTypes(Route route) {
    // This would be extracted from route instructions in a real implementation
    return ['residential', 'primary'];
  }

  int _estimateTrafficLights(Route route) {
    // Estimate based on route distance and urban density
    return (route.distance.inKilometers * 2).round();
  }

  double _estimateElevationGain(Route route) {
    // This would use elevation data in a real implementation
    return route.distance.inKilometers * 50; // Rough estimate
  }

  double _estimateElevationLoss(Route route) {
    // This would use elevation data in a real implementation
    return route.distance.inKilometers * 30; // Rough estimate
  }

  void dispose() {
    for (final cancelToken in _cancelTokens.values) {
      cancelToken.cancel('Repository disposed');
    }
    _cancelTokens.clear();
  }
}
