import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/location/domain/entities/current_location.dart';

/// Data source for location services using Geolocator.
class LocationDatasource {
  final GeolocatorPlatform _geolocator;
  final Logger _logger;

  StreamSubscription<Position>? _positionSubscription;
  final _locationController = StreamController<CurrentLocation>.broadcast();
  final _serviceStatusController = StreamController<bool>.broadcast();

  LocationOptions? _currentOptions;
  bool _isTracking = false;
  CurrentLocation? _lastLocation;

  // Location statistics
  int _totalUpdates = 0;
  int _successfulUpdates = 0;
  int _failedUpdates = 0;
  final List<double> _accuracies = [];
  DateTime? _lastUpdateTime;
  DateTime? _trackingStartTime;

  LocationDatasource({
    required GeolocatorPlatform geolocator,
    required Logger logger,
  })  : _geolocator = geolocator,
        _logger = logger;

  /// Get current location
  Future<CurrentLocation> getCurrentLocation() async {
    try {
      _logger.d('Getting current location...');

      final hasPermission = await _checkPermission();
      if (!hasPermission) {
        throw const PermissionException('Location permission not granted');
      }

      final position = await _geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final location = _convertPositionToLocation(position);
      _updateLocationStats(location);

      _logger.d('Location obtained: ${location.formattedCoordinates}');
      return location;

    } catch (error) {
      _logger.e('Get location failed: $error');
      _failedUpdates++;
      throw LocationException('Failed to get location: ${error.toString()}');
    }
  }

  /// Stream of location updates
  Stream<CurrentLocation> getLocationStream() {
    return _locationController.stream;
  }

  /// Get location with specific options
  Future<CurrentLocation> getLocationWithOptions(LocationOptions options) async {
    try {
      _logger.d('Getting location with options: $options');

      final hasPermission = await _checkPermission();
      if (!hasPermission) {
        throw const PermissionException('Location permission not granted');
      }

      final locationSettings = _convertOptionsToSettings(options);

      final position = await _geolocator.getCurrentPosition(
        desiredAccuracy: locationSettings.accuracy,
        timeLimit: const Duration(seconds: 30),
      );

      final location = _convertPositionToLocation(position);
      _updateLocationStats(location);

      return location;

    } catch (error) {
      _logger.e('Get location with options failed: $error');
      _failedUpdates++;
      throw LocationException('Failed to get location: ${error.toString()}');
    }
  }

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await _geolocator.isLocationServiceEnabled();
    } catch (error) {
      _logger.e('Check location service failed: $error');
      return false;
    }
  }

  /// Check location permission status
  Future<LocationPermissionStatus> checkPermissionStatus() async {
    try {
      final permission = await _geolocator.checkPermission();

      return switch (permission) {
        LocationPermission.denied => LocationPermissionStatus.denied,
        LocationPermission.deniedForever => LocationPermissionStatus.deniedForever,
        LocationPermission.whileInUse => LocationPermissionStatus.whileInUse,
        LocationPermission.always => LocationPermissionStatus.always,
      };
    } catch (error) {
      _logger.e('Check permission status failed: $error');
      return LocationPermissionStatus.denied;
    }
  }

  /// Request location permissions
  Future<bool> requestPermissions() async {
    try {
      _logger.i('Requesting location permissions...');

      final permission = await _geolocator.requestPermission();

      final granted = permission == LocationPermission.whileInUse ||
                     permission == LocationPermission.always;

      if (granted) {
        _logger.i('Location permission granted');
      } else {
        _logger.w('Location permission denied');
      }

      return granted;

    } catch (error) {
      _logger.e('Request permissions failed: $error');
      return false;
    }
  }

  /// Request permission for background location
  Future<bool> requestBackgroundPermission() async {
    try {
      _logger.i('Requesting background location permission...');

      final permission = await _geolocator.requestPermission();

      // Background location requires "always" permission
      final granted = permission == LocationPermission.always;

      if (granted) {
        _logger.i('Background location permission granted');
      } else {
        _logger.w('Background location permission denied');
      }

      return granted;

    } catch (error) {
      _logger.e('Request background permission failed: $error');
      return false;
    }
  }

  /// Request permission for "always" location access
  Future<bool> requestAlwaysPermission() async {
    return await requestBackgroundPermission();
  }

  /// Start location tracking
  Future<void> startTracking({LocationOptions? options}) async {
    try {
      if (_isTracking) {
        _logger.w('Already tracking location');
        return;
      }

      _logger.i('Starting location tracking...');

      final hasPermission = await _checkPermission();
      if (!hasPermission) {
        throw const PermissionException('Location permission not granted');
      }

      _currentOptions = options ?? LocationOptions.forNavigation();
      final locationSettings = _convertOptionsToSettings(_currentOptions!);

      _positionSubscription = _geolocator.getPositionStream(
        locationSettings: locationSettings,
      ).listen(
        (position) {
          _totalUpdates++;
          _successfulUpdates++;

          final location = _convertPositionToLocation(position);
          _lastLocation = location;
          _updateLocationStats(location);

          _locationController.add(location);
          _logger.d('Location update: ${location.formattedCoordinates}');
        },
        onError: (error) {
          _totalUpdates++;
          _failedUpdates++;
          _logger.e('Location tracking error: $error');
        },
      );

      _isTracking = true;
      _trackingStartTime = DateTime.now();

      _logger.i('Location tracking started');

    } catch (error) {
      _logger.e('Start tracking failed: $error');
      _isTracking = false;
      rethrow;
    }
  }

  /// Stop location tracking
  Future<void> stopTracking() async {
    try {
      if (!_isTracking) {
        _logger.w('Not currently tracking location');
        return;
      }

      _logger.i('Stopping location tracking...');

      await _positionSubscription?.cancel();
      _positionSubscription = null;

      _isTracking = false;

      // Reset tracking start time but keep stats
      _trackingStartTime = null;

      _logger.i('Location tracking stopped');

    } catch (error) {
      _logger.e('Stop tracking failed: $error');
    }
  }

  /// Check if currently tracking
  bool get isTracking => _isTracking;

  /// Get last known location
  CurrentLocation? get lastKnownLocation => _lastLocation;

  /// Get location statistics
  LocationStats get locationStats {
    final averageAccuracy = _accuracies.isEmpty
        ? 0.0
        : _accuracies.reduce((a, b) => a + b) / _accuracies.length;

    final bestAccuracy = _accuracies.isEmpty
        ? 0.0
        : _accuracies.reduce((a, b) => a < b ? a : b);

    final worstAccuracy = _accuracies.isEmpty
        ? 0.0
        : _accuracies.reduce((a, b) => a > b ? a : b);

    final now = DateTime.now();
    final trackingTime = _trackingStartTime != null
        ? now.difference(_trackingStartTime!)
        : Duration.zero;

    return LocationStats(
      totalUpdates: _totalUpdates,
      successfulUpdates: _successfulUpdates,
      failedUpdates: _failedUpdates,
      averageAccuracy: averageAccuracy,
      bestAccuracy: bestAccuracy,
      worstAccuracy: worstAccuracy,
      averageUpdateInterval: Duration.zero, // Would be calculated from timestamps
      lastUpdateTime: _lastUpdateTime,
      totalTrackingTime: trackingTime,
    );
  }

  /// Stream of location service status changes
  Stream<bool> get serviceStatusStream {
    return _geolocator.getServiceStatusStream().map((status) {
      final isEnabled = status == ServiceStatus.enabled;
      _serviceStatusController.add(isEnabled);
      return isEnabled;
    });
  }

  /// Check if GPS is available
  Future<bool> isGPSAvailable() async {
    try {
      return await _geolocator.isLocationServiceEnabled();
    } catch (error) {
      _logger.e('Check GPS availability failed: $error');
      return false;
    }
  }

  /// Check if device has compass
  Future<bool> hasCompass() async {
    // Geolocator doesn't provide compass info directly
    // This would require additional sensors package
    return true; // Assume most devices have compass
  }

  /// Get current heading stream
  Stream<double> get headingStream {
    return _geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
        timeLimit: Duration(seconds: 5),
      ),
    ).map((position) => position.heading);
  }

  /// Get elevation at location
  Future<double> getElevation(LatLng location) async {
    // Geolocator doesn't provide elevation data
    // This would require additional elevation service
    return 0.0; // Return sea level as default
  }

  /// Check if location is in geofence
  Future<bool> isInGeofence({
    required LatLng location,
    required LatLng center,
    required double radius,
  }) async {
    final distance = Geolocator.distanceBetween(
      center.latitude,
      center.longitude,
      location.latitude,
      location.longitude,
    );

    return distance <= radius;
  }

  /// Reset location statistics
  void resetStats() {
    _totalUpdates = 0;
    _successfulUpdates = 0;
    _failedUpdates = 0;
    _accuracies.clear();
    _lastUpdateTime = null;
    _trackingStartTime = null;
  }

  // Helper methods

  Future<bool> _checkPermission() async {
    final permission = await _geolocator.checkPermission();
    return permission == LocationPermission.whileInUse ||
           permission == LocationPermission.always;
  }

  CurrentLocation _convertPositionToLocation(Position position) {
    return CurrentLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      altitude: position.altitude,
      accuracy: position.accuracy,
      speed: position.speed,
      heading: position.heading,
      timestamp: position.timestamp,
      isMocked: position.isMocked,
      floor: 0.0, // Geolocator doesn't provide floor info
    );
  }

  LocationSettings _convertOptionsToSettings(LocationOptions options) {
    return LocationSettings(
      accuracy: _convertAccuracy(options.accuracy),
      distanceFilter: options.distanceFilter,
      timeLimit: Duration(milliseconds: options.timeInterval),
    );
  }

  LocationAccuracy _convertAccuracy(LocationAccuracy accuracy) {
    return switch (accuracy) {
      LocationAccuracy.low => LocationAccuracy.low,
      LocationAccuracy.medium => LocationAccuracy.medium,
      LocationAccuracy.high => LocationAccuracy.high,
      LocationAccuracy.best => LocationAccuracy.best,
      LocationAccuracy.navigation => LocationAccuracy.bestForNavigation,
    };
  }

  void _updateLocationStats(CurrentLocation location) {
    _accuracies.add(location.accuracy);
    _lastUpdateTime = location.timestamp;

    // Keep only last 100 accuracy readings
    if (_accuracies.length > 100) {
      _accuracies.removeAt(0);
    }
  }

  /// Dispose resources
  Future<void> dispose() async {
    await stopTracking();
    await _locationController.close();
    await _serviceStatusController.close();
    resetStats();
  }
}
