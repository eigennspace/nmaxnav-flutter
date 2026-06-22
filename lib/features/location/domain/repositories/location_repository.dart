import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/location/domain/entities/current_location.dart';
import 'package:latlong2/latlong.dart';

/// Repository for location services.
abstract class LocationRepository {
  /// Get current location
  Future<Result<CurrentLocation>> getCurrentLocation();

  /// Stream of location updates
  Stream<CurrentLocation> getLocationStream();

  /// Get location with specific options
  Future<Result<CurrentLocation>> getLocationWithOptions(LocationOptions options);

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled();

  /// Check location permission status
  Future<LocationPermissionStatus> checkPermissionStatus();

  /// Request location permissions
  Future<Result<bool>> requestPermissions();

  /// Request permission for background location
  Future<Result<bool>> requestBackgroundPermission();

  /// Request permission for "always" location access
  Future<Result<bool>> requestAlwaysPermission();

  /// Start location tracking with options
  Future<Result<void>> startTracking({LocationOptions? options});

  /// Stop location tracking
  Future<Result<void>> stopTracking();

  /// Check if currently tracking
  bool get isTracking;

  /// Get last known location
  CurrentLocation? get lastKnownLocation;

  /// Get location accuracy status
  Future<Result<LocationAccuracyStatus>> getAccuracyStatus();

  /// Get distance between two points
  double calculateDistance(LatLng from, LatLng to);

  /// Calculate bearing between two points
  double calculateBearing(LatLng from, LatLng to);

  /// Calculate ETA based on current speed and distance
  Duration calculateETA(double distanceKm, double speedMs);

  /// Get location statistics
  LocationStats get locationStats;

  /// Clear location history
  Future<Result<void>> clearLocationHistory();

  /// Get location history
  Future<Result<List<CurrentLocation>>> getLocationHistory({
    DateTime? startTime,
    DateTime? endTime,
    int limit = 100,
  });

  /// Stream of location service status changes
  Stream<LocationServiceStatus> get serviceStatusStream;

  /// Check if GPS is available
  Future<bool> isGPSAvailable();

  /// Check if device has compass
  Future<bool> hasCompass();

  /// Get current heading (compass direction)
  Stream<double> get headingStream;

  /// Get elevation at location
  Future<Result<double>> getElevation(LatLng location);

  /// Check if location is in geofence
  Future<Result<bool>> isInGeofence({
    required LatLng location,
    required LatLng center,
    required double radius,
  });
}

/// Location accuracy status
class LocationAccuracyStatus {
  final double accuracy; // in meters
  final bool isAccurate;
  final bool isHighlyAccurate;
  final LocationAccuracy accuracyLevel;
  final DateTime timestamp;

  const LocationAccuracyStatus({
    required this.accuracy,
    required this.isAccurate,
    required this.isHighlyAccurate,
    required this.accuracyLevel,
    required this.timestamp,
  });

  /// Check if accuracy status is stale (older than 30 seconds)
  bool get isStale => DateTime.now().difference(timestamp).inSeconds > 30;

  @override
  String toString() {
    return 'LocationAccuracyStatus('
        'accuracy: ${accuracy.toStringAsFixed(1)}m, '
        'level: ${accuracyLevel.name}, '
        'accurate: $isAccurate'
        ')';
  }
}

/// Location statistics for monitoring
class LocationStats {
  final int totalUpdates;
  final int successfulUpdates;
  final int failedUpdates;
  final double averageAccuracy;
  final double bestAccuracy;
  final double worstAccuracy;
  final Duration averageUpdateInterval;
  final DateTime? lastUpdateTime;
  final Duration totalTrackingTime;

  const LocationStats({
    required this.totalUpdates,
    required this.successfulUpdates,
    required this.failedUpdates,
    required this.averageAccuracy,
    required this.bestAccuracy,
    required this.worstAccuracy,
    required this.averageUpdateInterval,
    this.lastUpdateTime,
    required this.totalTrackingTime,
  });

  /// Get success rate (0-1)
  double get successRate {
    if (totalUpdates == 0) return 0.0;
    return successfulUpdates / totalUpdates;
  }

  /// Get failure rate (0-1)
  double get failureRate {
    if (totalUpdates == 0) return 0.0;
    return failedUpdates / totalUpdates;
  }

  /// Check if location tracking is healthy
  bool get isHealthy =>
      successRate > 0.9 &&
      averageAccuracy < 50.0 &&
      !isStale;

  /// Check if data is stale (no updates in 5 minutes)
  bool get isStale {
    if (lastUpdateTime == null) return true;
    return DateTime.now().difference(lastUpdateTime!).inMinutes > 5;
  }

  @override
  String toString() {
    return 'LocationStats('
        'updates: $totalUpdates, '
        'success_rate: ${(successRate * 100).toStringAsFixed(1)}%, '
        'avg_accuracy: ${averageAccuracy.toStringAsFixed(1)}m, '
        'best_accuracy: ${bestAccuracy.toStringAsFixed(1)}m, '
        'tracking_time: ${totalTrackingTime.inMinutes}min'
        ')';
  }
}
