import 'package:flutter_map/flutter_map.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';
import 'package:latlong2/latlong.dart' as lat;

part 'route.freezed.dart';
part 'route.g.dart';

@freezed
class Route with _$Route {
  const factory Route({
    required String id,
    required LatLng startPoint,
    required LatLng endPoint,
    required String polyline, // Encoded polyline string
    required Distance distance,
    required RouteDuration duration,
    @Default([]) List<NavigationInstruction> instructions,
    @Default('driving') String profile, // 'driving', 'cycling', 'walking'
    @Default(false) bool isCached,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) = _Route;

  factory Route.fromJson(Map<String, dynamic> json) => _$RouteFromJson(json);

  const Route._();

  /// Get route bounds for map display
  LatLngBounds get bounds {
    final points = decodePolyline(polyline);
    if (points.isEmpty) {
      return LatLngBounds(startPoint, endPoint);
    }

    final latitudes = points.map((p) => p.latitude).toList();
    final longitudes = points.map((p) => p.longitude).toList();

    return LatLngBounds(
      LatLng(latitudes.reduce((a, b) => a < b ? a : b),
          longitudes.reduce((a, b) => a < b ? a : b)),
      LatLng(latitudes.reduce((a, b) => a > b ? a : b),
          longitudes.reduce((a, b) => a > b ? a : b)),
    );
  }

  /// Decode polyline to list of LatLng points
  List<LatLng> decodePolyline(String encoded) {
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

  /// Check if route is expired
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Get remaining time if this is an active route
  Duration get remainingTime {
    if (createdAt == null) return duration.duration;
    final elapsed = DateTime.now().difference(createdAt!);
    return duration.duration - elapsed;
  }

  /// Get progress percentage (0-100)
  double get progress {
    if (createdAt == null || duration.duration == Duration.zero) return 0.0;
    final elapsed = DateTime.now().difference(createdAt!);
    final progress = elapsed.inMilliseconds / duration.duration.inMilliseconds;
    return (progress * 100).clamp(0.0, 100.0);
  }
}

@freezed
class Distance with _$Distance {
  const factory Distance.meters({
    required int value,
  }) = DistanceMeters;

  const factory Distance.kilometers({
    required double value,
  }) = DistanceKilometers;

  const factory Distance.miles({
    required double value,
  }) = DistanceMiles;

  factory Distance.fromJson(Map<String, dynamic> json) => _$DistanceFromJson(json);

  const Distance._();

  /// Get distance in meters
  int get inMeters {
    return when(
      meters: (value) => value,
      kilometers: (value) => (value * 1000).round(),
      miles: (value) => (value * 1609.34).round(),
    );
  }

  /// Get distance in kilometers
  double get inKilometers {
    return when(
      meters: (value) => value / 1000,
      kilometers: (value) => value,
      miles: (value) => value * 1.60934,
    );
  }

  /// Get distance in miles
  double get inMiles {
    return when(
      meters: (value) => value / 1609.34,
      kilometers: (value) => value / 1.60934,
      miles: (value) => value,
    );
  }

  /// Get formatted string for display
  String formatted({String unit = 'metric'}) {
    if (unit == 'imperial') {
      final miles = inMiles;
      if (miles < 0.1) {
        final feet = (miles * 5280).round();
        return '$feet ft';
      }
      return '${miles.toStringAsFixed(1)} mi';
    } else {
      final km = inKilometers;
      if (km < 1.0) {
        return '${(km * 1000).round()} m';
      }
      return '${km.toStringAsFixed(1)} km';
    }
  }
}

@freezed
class RouteDuration with _$RouteDuration {
  const factory RouteDuration.seconds({
    required int value,
  }) = DurationSeconds;

  const factory RouteDuration.minutes({
    required int value,
  }) = DurationMinutes;

  const factory RouteDuration.hours({
    required double value,
  }) = DurationHours;

  factory RouteDuration.fromJson(Map<String, dynamic> json) => _$RouteDurationFromJson(json);

  const RouteDuration._();

  /// Get duration as Duration object
  Duration get duration {
    return when(
      seconds: (value) => Duration(seconds: value),
      minutes: (value) => Duration(minutes: value),
      hours: (value) => Duration(
        milliseconds: (value * 3600 * 1000).round(),
      ),
    );
  }

  /// Get duration in seconds
  int get inSeconds {
    return when(
      seconds: (value) => value,
      minutes: (value) => value * 60,
      hours: (value) => (value * 3600).round(),
    );
  }

  /// Get duration in minutes
  int get inMinutes {
    return when(
      seconds: (value) => (value / 60).round(),
      minutes: (value) => value,
      hours: (value) => (value * 60).round(),
    );
  }

  /// Get duration in hours
  double get inHours {
    return when(
      seconds: (value) => value / 3600,
      minutes: (value) => value / 60,
      hours: (value) => value,
    );
  }

  /// Get formatted string for display
  String formatted() {
    final duration = this.duration;
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }
}

@freezed
class NavigationInstruction with _$NavigationInstruction {
  const factory NavigationInstruction({
    required String action, // 'turn left', 'straight', 'u-turn', etc.
    required double distance, // Distance to this instruction in km
    required RouteDuration duration, // Time to this instruction
    required LatLng position, // Position where this instruction occurs
    @Default('') String streetName, // Name of the street
    @Default(0) int turnAngle, // Turn angle in degrees
    @Default(0) int stepIndex, // Index in the route steps
    @Default(false) bool isDeparture,
    @Default(false) bool isArrival,
  }) = _NavigationInstruction;

  factory NavigationInstruction.fromJson(Map<String, dynamic> json) =>
      _$NavigationInstructionFromJson(json);

  const NavigationInstruction._();

  /// Get instruction type for icon selection
  InstructionType get type {
    final actionLower = action.toLowerCase();

    if (actionLower.contains('straight') || actionLower.contains('continue')) {
      return InstructionType.straight;
    } else if (actionLower.contains('left')) {
      if (actionLower.contains('slight')) {
        return InstructionType.slightLeft;
      } else if (actionLower.contains('sharp')) {
        return InstructionType.sharpLeft;
      } else {
        return InstructionType.turnLeft;
      }
    } else if (actionLower.contains('right')) {
      if (actionLower.contains('slight')) {
        return InstructionType.slightRight;
      } else if (actionLower.contains('sharp')) {
        return InstructionType.sharpRight;
      } else {
        return InstructionType.turnRight;
      }
    } else if (actionLower.contains('u-turn')) {
      return InstructionType.uTurn;
    } else if (actionLower.contains('roundabout')) {
      return InstructionType.roundabout;
    } else if (actionLower.contains('arrive') || actionLower.contains('reached')) {
      return InstructionType.arrive;
    } else {
      return InstructionType.unknown;
    }
  }

  /// Get formatted distance string
  String formattedDistance({String unit = 'metric'}) {
    final distanceObj = Distance.kilometers(value: distance);
    return distanceObj.formatted(unit: unit);
  }

  /// Get formatted instruction text
  String formattedInstruction({bool includeStreet = true}) {
    final buffer = StringBuffer(action);

    if (includeStreet && streetName.isNotEmpty) {
      buffer.write(' onto $streetName');
    }

    return buffer.toString().trim();
  }
}

/// Navigation instruction types for icon mapping
enum InstructionType {
  straight,
  turnLeft,
  turnRight,
  slightLeft,
  slightRight,
  sharpLeft,
  sharpRight,
  uTurn,
  roundabout,
  arrive,
  departure,
  unknown,
}

/// Route profile types
enum RouteProfile {
  driving,
  cycling,
  walking,
}

/// Route calculation options
class RouteOptions {
  final RouteProfile profile;
  final bool alternativeRoutes;
  final int maxAlternatives;
  final bool includeSteps;
  final String overview; // 'full', 'simplified', 'false'

  const RouteOptions({
    this.profile = RouteProfile.driving,
    this.alternativeRoutes = false,
    this.maxAlternatives = 3,
    this.includeSteps = true,
    this.overview = 'full',
  });

  /// Get profile string for API
  String get profileString {
    return switch (profile) {
      RouteProfile.driving => 'driving',
      RouteProfile.cycling => 'cycling',
      RouteProfile.walking => 'foot',
    };
  }

  /// Convert to query parameters
  Map<String, dynamic> toQueryParams() {
    return {
      'profile': profileString,
      'alternatives': alternativeRoutes,
      'steps': includeSteps,
      'overview': overview,
    };
  }
}
