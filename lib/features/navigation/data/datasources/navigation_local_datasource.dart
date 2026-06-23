import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/database/app_database.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:latlong2/latlong.dart' as lat;

/// Local data source for navigation caching using Drift database.
class NavigationLocalDataSource {
  final AppDatabase _database;
  final Logger _logger;

  NavigationLocalDataSource({
    required AppDatabase database,
    required Logger logger,
  })  : _database = database,
        _logger = logger;

  /// Cache a route in the local database
  Future<void> cacheRoute(Route route) async {
    try {
      final cachedRoute = CachedRoutesCompanion(
        id: Value(route.id),
        startLat: Value(route.startPoint.latitude),
        startLon: Value(route.startPoint.longitude),
        endLat: Value(route.endPoint.latitude),
        endLon: Value(route.endPoint.longitude),
        profile: Value(route.profile),
        polyline: Value(route.polyline),
        distance: Value(route.distance.inMeters),
        duration: Value(route.duration.inSeconds),
        instructionsJson: Value(_encodeInstructions(route.instructions)),
        createdAt: Value(route.createdAt ?? DateTime.now()),
        expiresAt: Value(route.expiresAt ?? DateTime.now().add(const Duration(hours: 24))),
        accessCount: Value(0),
        lastAccessed: Value(DateTime.now()),
      );

      await _database.insertCachedRoute(cachedRoute);
      _logger.d('Route cached: ${route.id}');

    } catch (error) {
      _logger.e('Cache error: $error');
      throw CacheException('Failed to cache route: ${error.toString()}');
    }
  }

  /// Get cached route by ID
  Future<Route?> getCachedRoute(String routeId) async {
    try {
      final cached = await _database.getCachedRoute(routeId);

      if (cached == null) {
        return null;
      }

      // Check if cache is expired
      if (DateTime.now().isAfter(cached.expiresAt)) {
        _logger.d('Cached route expired: $routeId');
        await deleteCachedRoute(routeId);
        return null;
      }

      // Update access statistics
      await _database.incrementRouteAccessCount(routeId);

      // Parse instructions if available
      List<NavigationInstruction> instructions = [];
      if (cached.instructionsJson != null && cached.instructionsJson!.isNotEmpty) {
        try {
          instructions = _decodeInstructions(cached.instructionsJson!);
        } catch (e) {
          _logger.w('Failed to decode instructions: $e');
        }
      }

      return Route(
        id: cached.id,
        startPoint: lat.LatLng(cached.startLat, cached.startLon),
        endPoint: lat.LatLng(cached.endLat, cached.endLon),
        polyline: cached.polyline,
        distance: Distance.meters(value: cached.distance),
        duration: RouteDuration.seconds(value: cached.duration),
        instructions: instructions,
        profile: cached.profile,
        isCached: true,
        createdAt: cached.createdAt,
        expiresAt: cached.expiresAt,
      );

    } catch (error) {
      _logger.e('Get cache error: $error');
      return null;
    }
  }

  /// Delete cached route
  Future<void> deleteCachedRoute(String routeId) async {
    try {
      await _database.deleteCachedRoute(routeId);
      _logger.d('Cached route deleted: $routeId');

    } catch (error) {
      _logger.e('Delete cache error: $error');
      throw CacheException('Failed to delete cached route: ${error.toString()}');
    }
  }

  /// Clear expired routes from cache
  Future<void> clearExpiredRoutes() async {
    try {
      await _database.clearExpiredRoutes();
      _logger.i('Expired routes cleared');

    } catch (error) {
      _logger.e('Clear expired error: $error');
      throw CacheException('Failed to clear expired routes: ${error.toString()}');
    }
  }

  /// Get all cached routes
  Future<List<Route>> getAllCachedRoutes() async {
    try {
      final cachedRoutes = await _database.select(_database.cachedRoutes).get();

      final routes = <Route>[];

      for (final cached in cachedRoutes) {
        final route = Route(
          id: cached.id,
          startPoint: lat.LatLng(cached.startLat, cached.startLon),
          endPoint: lat.LatLng(cached.endLat, cached.endLon),
          polyline: cached.polyline,
          distance: Distance.meters(value: cached.distance),
          duration: RouteDuration.seconds(value: cached.duration),
          profile: cached.profile,
          isCached: true,
          createdAt: cached.createdAt,
          expiresAt: cached.expiresAt,
        );

        routes.add(route);
      }

      return routes;

    } catch (error) {
      _logger.e('Get all cached routes error: $error');
      throw CacheException('Failed to get cached routes: ${error.toString()}');
    }
  }

  /// Get cache statistics
  Future<CacheStats> getCacheStats() async {
    try {
      final allRoutes = await getAllCachedRoutes();
      final now = DateTime.now();

      final expiredRoutes = allRoutes.where((r) => r.isExpired).length;
      final validRoutes = allRoutes.length - expiredRoutes;
      final totalSize = _calculateCacheSize(allRoutes);

      return CacheStats(
        totalRoutes: allRoutes.length,
        validRoutes: validRoutes,
        expiredRoutes: expiredRoutes,
        totalSizeBytes: totalSize,
      );

    } catch (error) {
      _logger.e('Get cache stats error: $error');
      throw CacheException('Failed to get cache stats: ${error.toString()}');
    }
  }

  /// Increment route access count
  Future<void> incrementRouteAccessCount(String routeId) async {
    try {
      await _database.incrementRouteAccessCount(routeId);
    } catch (error) {
      _logger.e('Increment access count error: $error');
    }
  }

  /// Helper method to encode instructions to JSON
  String _encodeInstructions(List<NavigationInstruction> instructions) {
    if (instructions.isEmpty) return '[]';

    final encoded = instructions.map((inst) => {
      'action': inst.action,
      'distance': inst.distance,
      'duration': inst.duration.inSeconds,
      'position': {
        'latitude': inst.position.latitude,
        'longitude': inst.position.longitude,
      },
      'streetName': inst.streetName,
      'turnAngle': inst.turnAngle,
      'stepIndex': inst.stepIndex,
    }).toList();

    return encoded.toString();
  }

  /// Helper method to decode instructions from JSON
  List<NavigationInstruction> _decodeInstructions(String json) {
    try {
      final decoded = jsonDecode(json) as List;
      return decoded.map((item) {
        final data = item as Map<String, dynamic>;
        final positionData = data['position'] as Map<String, dynamic>;

        return NavigationInstruction(
          action: data['action'] as String,
          distance: (data['distance'] as num).toDouble(),
          duration: RouteDuration.seconds(value: data['duration'] as int),
          position: lat.LatLng(
            positionData['latitude'] as double,
            positionData['longitude'] as double,
          ),
          streetName: data['streetName'] as String? ?? '',
          turnAngle: data['turnAngle'] as int? ?? 0,
          stepIndex: data['stepIndex'] as int? ?? 0,
        );
      }).toList();
    } catch (error) {
      _logger.e('Failed to decode instructions: $error');
      return [];
    }
  }

  /// Calculate cache size in bytes
  int _calculateCacheSize(List<Route> routes) {
    // Rough estimation of cache size
    final totalCharacters = routes.fold<int>(
      0,
      (sum, route) => sum + route.polyline.length + (route.id.length * 2),
    );
    return totalCharacters * 2; // 2 bytes per character (UTF-16)
  }
}

/// Cache statistics for monitoring
class CacheStats {
  final int totalRoutes;
  final int validRoutes;
  final int expiredRoutes;
  final int totalSizeBytes;

  const CacheStats({
    required this.totalRoutes,
    required this.validRoutes,
    required this.expiredRoutes,
    required this.totalSizeBytes,
  });

  double get sizeInMB => totalSizeBytes / (1024 * 1024);

  @override
  String toString() {
    return 'CacheStats('
        'total: $totalRoutes, '
        'valid: $validRoutes, '
        'expired: $expiredRoutes, '
        'size: ${sizeInMB.toStringAsFixed(2)} MB'
        ')';
  }
}
