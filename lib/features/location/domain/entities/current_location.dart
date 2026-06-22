import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'current_location.freezed.dart';
part 'current_location.g.dart';

@freezed
class CurrentLocation with _$CurrentLocation {
  const factory CurrentLocation({
    required double latitude,
    required double longitude,
    @Default(0.0) double altitude, // in meters
    @Default(0.0) double accuracy, // in meters
    @Default(0.0) double speed, // in m/s
    @Default(0.0) double heading, // in degrees (0-360)
    @Default(0.0) double floor,
    required DateTime timestamp,
    @Default(false) bool isMocked,
    @Default(false) bool isIndoor,
  }) = _CurrentLocation;

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      _$CurrentLocationFromJson(json);

  const CurrentLocation._();

  /// Get coordinates as LatLng
  LatLng get coordinates => LatLng(latitude, longitude);

  /// Check if location is accurate enough for navigation
  bool get isAccurate => accuracy <= 100.0; // 100 meters threshold

  /// Check if location is highly accurate
  bool get isHighlyAccurate => accuracy <= 10.0; // 10 meters threshold

  /// Get speed in km/h
  double get speedInKmh => speed * 3.6;

  /// Get speed in mph
  double get speedInMph => speed * 2.237;

  /// Check if user is moving
  bool get isMoving => speed > 1.0; // 1 m/s threshold

  /// Check if user is stationary
  bool get isStationary => !isMoving;

  /// Get cardinal direction from heading
  String get cardinalDirection {
    if (heading >= 337.5 || heading < 22.5) return 'N';
    if (heading >= 22.5 && heading < 67.5) return 'NE';
    if (heading >= 67.5 && heading < 112.5) return 'E';
    if (heading >= 112.5 && heading < 157.5) return 'SE';
    if (heading >= 157.5 && heading < 202.5) return 'S';
    if (heading >= 202.5 && heading < 247.5) return 'SW';
    if (heading >= 247.5 && heading < 292.5) return 'W';
    return 'NW';
  }

  /// Get formatted coordinates string
  String get formattedCoordinates {
    return '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';
  }

  /// Get age of location data in seconds
  int get ageInSeconds => DateTime.now().difference(timestamp).inSeconds;

  /// Check if location data is stale (older than 30 seconds)
  bool get isStale => ageInSeconds > 30;

  /// Check if location data is fresh (less than 10 seconds old)
  bool get isFresh => ageInSeconds < 10;
}

/// Location tracking options
class LocationOptions {
  final LocationAccuracy accuracy;
  final int distanceFilter; // in meters
  final int timeInterval; // in milliseconds
  final bool includeAltitude;
  final bool includeSpeed;
  final bool includeHeading;
  final bool allowBackgroundUpdates;

  const LocationOptions({
    this.accuracy = LocationAccuracy.high,
    this.distanceFilter = 5,
    this.timeInterval = 1000,
    this.includeAltitude = true,
    this.includeSpeed = true,
    this.includeHeading = true,
    this.allowBackgroundUpdates = false,
  });

  /// Create navigation-optimized options
  factory LocationOptions.forNavigation() {
    return const LocationOptions(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5,
      timeInterval: 1000,
      includeAltitude: true,
      includeSpeed: true,
      includeHeading: true,
      allowBackgroundUpdates: true,
    );
  }

  /// Create battery-saving options
  factory LocationOptions.forBatterySaving() {
    return const LocationOptions(
      accuracy: LocationAccuracy.medium,
      distanceFilter: 10,
      timeInterval: 5000,
      includeAltitude: false,
      includeSpeed: false,
      includeHeading: false,
      allowBackgroundUpdates: false,
    );
  }
}

/// Location accuracy levels
enum LocationAccuracy {
  low, // ~1000m accuracy
  medium, // ~100m accuracy
  high, // ~10m accuracy
  best, // ~1m accuracy (uses GPS + WiFi + cellular + sensors)
  navigation, // Highest accuracy for navigation (uses all available sensors)
}

/// Location permission status
enum LocationPermissionStatus {
  denied,
  deniedForever,
  whileInUse,
  always,
}

/// Location service status
enum LocationServiceStatus {
  disabled,
  enabled,
  permissionsNotGranted,
  permissionsPermanentlyDenied,
}
