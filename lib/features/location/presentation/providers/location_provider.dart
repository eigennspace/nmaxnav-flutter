import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/features/location/data/repositories/location_repository_impl.dart';
import 'package:nmaxnav_flutter/features/location/domain/entities/current_location.dart';
import 'package:nmaxnav_flutter/features/location/domain/repositories/location_repository.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:geolocator/geolocator.dart';

/// Provider for LocationRepository
final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  // Create a simple implementation for now
  return LocationRepositoryImpl();
});

/// Simple implementation of LocationRepository for testing
class LocationRepositoryImpl implements LocationRepository {
  final AppLoggerClass _logger = AppLoggerClass();

  @override
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      _logger.e('Error checking location service: $e');
      return false;
    }
  }

  @override
  Future<bool> hasPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (e) {
      _logger.e('Error checking location permission: $e');
      return false;
    }
  }

  @override
  Future<LocationPermissionStatus> checkPermissionStatus() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      switch (permission) {
        case LocationPermission.denied:
          return LocationPermissionStatus.denied;
        case LocationPermission.deniedForever:
          return LocationPermissionStatus.deniedForever;
        case LocationPermission.whileInUse:
          return LocationPermissionStatus.whileInUse;
        case LocationPermission.always:
          return LocationPermissionStatus.always;
        default:
          return LocationPermissionStatus.denied;
      }
    } catch (e) {
      _logger.e('Error checking permission status: $e');
      return LocationPermissionStatus.denied;
    }
  }

  @override
  Future<Result<bool>> requestPermissions() async {
    try {
      LocationPermission permission = await Geolocator.requestPermission();
      bool granted = permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
      return Result.success(granted);
    } catch (e) {
      _logger.e('Error requesting permissions: $e');
      return Result.failure(LocationPermissionFailure('Failed to request location permission'));
    }
  }

  @override
  Future<Result<Position>> getCurrentPosition() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      return Result.success(position);
    } catch (e) {
      _logger.e('Error getting current position: $e');
      return Result.failure(GPSFailure('Failed to get current position'));
    }
  }

  @override
  Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    );
  }
}
