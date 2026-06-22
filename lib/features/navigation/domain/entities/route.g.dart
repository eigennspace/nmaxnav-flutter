// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RouteImpl _$$RouteImplFromJson(Map<String, dynamic> json) => _$RouteImpl(
      id: json['id'] as String,
      startPoint: LatLng.fromJson(json['startPoint'] as Map<String, dynamic>),
      endPoint: LatLng.fromJson(json['endPoint'] as Map<String, dynamic>),
      polyline: json['polyline'] as String,
      distance: Distance.fromJson(json['distance'] as Map<String, dynamic>),
      duration:
          RouteDuration.fromJson(json['duration'] as Map<String, dynamic>),
      instructions: (json['instructions'] as List<dynamic>?)
              ?.map((e) =>
                  NavigationInstruction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      profile: json['profile'] as String? ?? 'driving',
      isCached: json['isCached'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$$RouteImplToJson(_$RouteImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startPoint': instance.startPoint,
      'endPoint': instance.endPoint,
      'polyline': instance.polyline,
      'distance': instance.distance,
      'duration': instance.duration,
      'instructions': instance.instructions,
      'profile': instance.profile,
      'isCached': instance.isCached,
      'createdAt': instance.createdAt?.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
    };

_$DistanceMetersImpl _$$DistanceMetersImplFromJson(Map<String, dynamic> json) =>
    _$DistanceMetersImpl(
      value: (json['value'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DistanceMetersImplToJson(
        _$DistanceMetersImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$DistanceKilometersImpl _$$DistanceKilometersImplFromJson(
        Map<String, dynamic> json) =>
    _$DistanceKilometersImpl(
      value: (json['value'] as num).toDouble(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DistanceKilometersImplToJson(
        _$DistanceKilometersImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$DistanceMilesImpl _$$DistanceMilesImplFromJson(Map<String, dynamic> json) =>
    _$DistanceMilesImpl(
      value: (json['value'] as num).toDouble(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DistanceMilesImplToJson(_$DistanceMilesImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$DurationSecondsImpl _$$DurationSecondsImplFromJson(
        Map<String, dynamic> json) =>
    _$DurationSecondsImpl(
      value: (json['value'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DurationSecondsImplToJson(
        _$DurationSecondsImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$DurationMinutesImpl _$$DurationMinutesImplFromJson(
        Map<String, dynamic> json) =>
    _$DurationMinutesImpl(
      value: (json['value'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DurationMinutesImplToJson(
        _$DurationMinutesImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$DurationHoursImpl _$$DurationHoursImplFromJson(Map<String, dynamic> json) =>
    _$DurationHoursImpl(
      value: (json['value'] as num).toDouble(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DurationHoursImplToJson(_$DurationHoursImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'runtimeType': instance.$type,
    };

_$NavigationInstructionImpl _$$NavigationInstructionImplFromJson(
        Map<String, dynamic> json) =>
    _$NavigationInstructionImpl(
      action: json['action'] as String,
      distance: (json['distance'] as num).toDouble(),
      duration:
          RouteDuration.fromJson(json['duration'] as Map<String, dynamic>),
      position: LatLng.fromJson(json['position'] as Map<String, dynamic>),
      streetName: json['streetName'] as String? ?? '',
      turnAngle: (json['turnAngle'] as num?)?.toInt() ?? 0,
      stepIndex: (json['stepIndex'] as num?)?.toInt() ?? 0,
      isDeparture: json['isDeparture'] as bool? ?? false,
      isArrival: json['isArrival'] as bool? ?? false,
    );

Map<String, dynamic> _$$NavigationInstructionImplToJson(
        _$NavigationInstructionImpl instance) =>
    <String, dynamic>{
      'action': instance.action,
      'distance': instance.distance,
      'duration': instance.duration,
      'position': instance.position,
      'streetName': instance.streetName,
      'turnAngle': instance.turnAngle,
      'stepIndex': instance.stepIndex,
      'isDeparture': instance.isDeparture,
      'isArrival': instance.isArrival,
    };
