import 'dart:math';
import 'package:latlong2/latlong.dart';

/// Simple distance utility class
class DistanceUtils {
  /// Calculate distance between two points in kilometers
  static double calculateDistance(LatLng from, LatLng to) {
    return DistanceBetween(from, to).inKilometers;
  }

  /// Calculate bearing between two points
  static double calculateBearing(LatLng from, LatLng to) {
    final lat1 = from.latitude * pi / 180;
    final lat2 = to.latitude * pi / 180;
    final deltaLon = (to.longitude - from.longitude) * pi / 180;

    final y = sin(deltaLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLon);

    final brng = atan2(y, x);
    return (brng * 180 / pi + 360) % 360;
  }
}

/// Distance between two points
class DistanceBetween {
  final LatLng from;
  final LatLng to;

  const DistanceBetween(this.from, this.to);

  /// Get distance in kilometers
  double get inKilometers {
    const double earthRadius = 6371000; // meters

    final dLat = (to.latitude - from.latitude) * pi / 180;
    final dLon = (to.longitude - from.longitude) * pi / 180;

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(from.latitude * pi / 180) * cos(to.latitude * pi / 180) *
        sin(dLon / 2) * sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return (earthRadius * c) / 1000;
  }

  /// Get distance in meters
  double get inMeters {
    return inKilometers * 1000;
  }

  /// Get distance in miles
  double get inMiles {
    return inKilometers / 1.60934;
  }
}

/// Length units for distance calculation
enum LengthUnit {
  Kilometer,
  Meter,
  Mile,
}

/// Distance utility class for calculations
class DistanceUtils {
  static double calculateDistance(LatLng from, LatLng to) {
    return Distance.between(from, to, unit: LengthUnit.Kilometer);
  }

  static double calculateBearing(LatLng from, LatLng to) {
    return Distance.bearing(from, to);
  }
}
