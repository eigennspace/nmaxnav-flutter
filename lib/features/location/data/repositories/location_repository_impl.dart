import 'dart:async';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/location/data/datasources/location_datasource.dart';
import 'package:nmaxnav_flutter/features/location/domain/entities/current_location.dart';
import 'package:nmaxnav_flutter/features/location/domain/repositories/location_repository.dart';
import 'package:latlong2/latlong.dart';

/// Implementation of location repository.
/// Handles location services with comprehensive error handling and statistics.
class LocationRepositoryImpl implements LocationRepository {
  final LocationDatasource _datasource;
  final Logger _logger;

  LocationRepositoryImpl({
    required LocationDatasource datasource,
    required Logger logger,
  })  : _datasource = datasource,
        _logger = logger;

  @override
  Future<Result<CurrentLocation>> getCurrentLocation() async {
    try {
      final location = await _datasource.getCurrentLocation();
      return Success(location);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Stream<CurrentLocation> getLocationStream() {
    return _datasource.getLocationStream();
  }

  @override
  Future<Result<CurrentLocation>> getLocationWithOptions(LocationOptions options) async {
    try {
      final location = await _datasource.getLocationWithOptions(options);
      return Success(location);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await _datasource.isLocationServiceEnabled();
    } catch (error) {
      _logger.e('Check location service failed: $error');
      return false;
    }
  }

  @override
  Future<LocationPermissionStatus> checkPermissionStatus() async {
    try {
      return await _datasource.checkPermissionStatus();
    } catch (error) {
      _logger.e('Check permission status failed: $error');
      return LocationPermissionStatus.denied;
    }
  }

  @override
  Future<Result<bool>> requestPermissions() async {
    try {
      final granted = await _datasource.requestPermissions();
      return Success(granted);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<bool>> requestBackgroundPermission() async {
    try {
      final granted = await _datasource.requestBackgroundPermission();
      return Success(granted);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<bool>> requestAlwaysPermission() async {
    try {
      final granted = await _datasource.requestAlwaysPermission();
      return Success(granted);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> startTracking({LocationOptions? options}) async {
    try {
      await _datasource.startTracking(options: options);
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> stopTracking() async {
    try {
      await _datasource.stopTracking();
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  bool get isTracking => _datasource.isTracking;

  @override
  CurrentLocation? get lastKnownLocation => _datasource.lastKnownLocation;

  @override
  Future<Result<LocationAccuracyStatus>> getAccuracyStatus() async {
    try {
      final location = await getCurrentLocation();
      if (location.isFailure()) {
        return Failure(location.failureOrNull!);
      }

      final currentLocation = location.dataOrNull!;
      final accuracyLevel = _determineAccuracyLevel(currentLocation.accuracy);

      return Success(LocationAccuracyStatus(
        accuracy: currentLocation.accuracy,
        isAccurate: currentLocation.isAccurate,
        isHighlyAccurate: currentLocation.isHighlyAccurate,
        accuracyLevel: accuracyLevel,
        timestamp: currentLocation.timestamp,
      ));
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  double calculateDistance(LatLng from, LatLng to) {
    const Distance distance = Distance();
    return distance.as(LengthUnit.Kilometer, from, to);
  }

  @override
  double calculateBearing(LatLng from, LatLng to) {
    const Distance distance = Distance();
    return distance.bearing(from, to);
  }

  @override
  Duration calculateETA(double distanceKm, double speedMs) {
    if (speedMs <= 0) return Duration.zero;

    final distanceM = distanceKm * 1000;
    final timeSeconds = distanceM / speedMs;
    return Duration(seconds: timeSeconds.round());
  }

  @override
  LocationStats get locationStats => _datasource.locationStats;

  @override
  Future<Result<void>> clearLocationHistory() async {
    try {
      // This would clear database history
      _datasource.resetStats();
      return const Success(null);
    } catch (error) {
      return Failure(CacheFailure('Failed to clear location history'));
    }
  }

  @override
  Future<Result<List<CurrentLocation>>> getLocationHistory({
    DateTime? startTime,
    DateTime? endTime,
    int limit = 100,
  }) async {
    try {
      // This would fetch from database
      // For now, return empty list
      return const Success([]);
    } catch (error) {
      return Failure(CacheFailure('Failed to get location history'));
    }
  }

  @override
  Stream<LocationServiceStatus> get serviceStatusStream {
    return _datasource.serviceStatusStream.map((isEnabled) {
      return isEnabled ? LocationServiceStatus.enabled : LocationServiceStatus.disabled;
    });
  }

  @override
  Future<bool> isGPSAvailable() async {
    try {
      return await _datasource.isGPSAvailable();
    } catch (error) {
      return false;
    }
  }

  @override
  Future<bool> hasCompass() async {
    try {
      return await _datasource.hasCompass();
    } catch (error) {
      return false;
    }
  }

  @override
  Stream<double> get headingStream => _datasource.headingStream;

  @override
  Future<Result<double>> getElevation(LatLng location) async {
    try {
      final elevation = await _datasource.getElevation(location);
      return Success(elevation);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<bool>> isInGeofence({
    required LatLng location,
    required LatLng center,
    required double radius,
  }) async {
    try {
      final isIn = await _datasource.isInGeofence(
        location: location,
        center: center,
        radius: radius,
      );
      return Success(isIn);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  // Helper methods

  LocationAccuracy _determineAccuracyLevel(double accuracy) {
    if (accuracy <= 1.0) return LocationAccuracy.best;
    if (accuracy <= 10.0) return LocationAccuracy.high;
    if (accuracy <= 100.0) return LocationAccuracy.medium;
    return LocationAccuracy.low;
  }

  void dispose() {
    _datasource.dispose();
  }
}
