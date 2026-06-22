import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:latlong2/latlong.dart';

/// Repository for navigation and routing operations.
abstract class NavigationRepository {
  /// Calculate a route between two points
  Future<Result<Route>> calculateRoute({
    required LatLng start,
    required LatLng end,
    RouteOptions? options,
  });

  /// Calculate multiple alternative routes
  Future<Result<List<Route>>> calculateAlternativeRoutes({
    required LatLng start,
    required LatLng end,
    int maxAlternatives = 3,
    RouteOptions? options,
  });

  /// Get cached route if available
  Future<Result<Route?>> getCachedRoute(String routeId);

  /// Cache a route for offline use
  Future<Result<void>> cacheRoute(Route route);

  /// Clear expired routes from cache
  Future<Result<void>> clearExpiredRoutes();

  /// Get route instructions from polyline
  Future<Result<List<NavigationInstruction>>> decodeInstructions(
    String encodedPolyline,
  );

  /// Find nearest point on route
  Future<Result<LatLng>> findNearestPointOnRoute({
    required Route route,
    required LatLng point,
    double tolerance = 0.0001,
  });

  /// Calculate remaining distance on route
  Future<Result<double>> calculateRemainingDistance({
    required Route route,
    required LatLng currentPosition,
  });

  /// Calculate ETA based on current speed
  Future<Result<Duration>> calculateETA({
    required double remainingDistance,
    required double currentSpeed, // in m/s
  });

  /// Check if position is on route
  Future<Result<bool>> isOnRoute({
    required Route route,
    required LatLng position,
    double tolerance = 0.0001,
  });

  /// Get current navigation instruction
  Future<Result<NavigationInstruction?>> getCurrentInstruction({
    required Route route,
    required LatLng currentPosition,
  });

  /// Update route with traffic data (if available)
  Future<Result<Route>> updateRouteWithTraffic(Route route);

  /// Cancel ongoing route calculation
  Future<Result<void>> cancelCalculation();

  /// Get route statistics
  Future<Result<RouteStats>> getRouteStats({
    required LatLng start,
    required LatLng end,
  });
}

/// Route statistics for planning
class RouteStats {
  final double averageSpeed; // in km/h
  final Duration estimatedTime;
  final double estimatedDistance; // in km
  final List<String> roadTypes;
  final int trafficLightCount;
  final int turnCount;
  final double elevationGain; // in meters
  final double elevationLoss; // in meters

  const RouteStats({
    required this.averageSpeed,
    required this.estimatedTime,
    required this.estimatedDistance,
    required this.roadTypes,
    required this.trafficLightCount,
    required this.turnCount,
    required this.elevationGain,
    required this.elevationLoss,
  });

  /// Get difficulty score (0-100)
  double get difficultyScore {
    var score = 0.0;

    // Add points for turns
    score += turnCount * 2;

    // Add points for traffic lights
    score += trafficLightCount * 1;

    // Add points for elevation changes
    final totalElevation = elevationGain + elevationLoss;
    score += (totalElevation / 10) * 3;

    // Add points for road complexity
    score += roadTypes.length * 5;

    // Normalize to 0-100
    return (score * 0.5).clamp(0.0, 100.0);
  }

  /// Get fuel consumption estimate
  double estimatedFuelConsumption({double efficiency = 8.0}) {
    // efficiency: km per liter
    return estimatedDistance / efficiency;
  }

  @override
  String toString() {
    return 'RouteStats('
        'distance: ${estimatedDistance.toStringAsFixed(1)} km, '
        'time: ${estimatedTime.inMinutes} min, '
        'avg_speed: ${averageSpeed.toStringAsFixed(1)} km/h, '
        'turns: $turnCount, '
        'traffic_lights: $trafficLightCount, '
        'elevation: +${elevationGain.toStringAsFixed(0)}m/-${elevationLoss.toStringAsFixed(0)}m'
        ')';
  }
}
