// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrentLocationImpl _$$CurrentLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentLocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      altitude: (json['altitude'] as num?)?.toDouble() ?? 0.0,
      accuracy: (json['accuracy'] as num?)?.toDouble() ?? 0.0,
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
      heading: (json['heading'] as num?)?.toDouble() ?? 0.0,
      floor: (json['floor'] as num?)?.toDouble() ?? 0.0,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isMocked: json['isMocked'] as bool? ?? false,
      isIndoor: json['isIndoor'] as bool? ?? false,
    );

Map<String, dynamic> _$$CurrentLocationImplToJson(
        _$CurrentLocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'altitude': instance.altitude,
      'accuracy': instance.accuracy,
      'speed': instance.speed,
      'heading': instance.heading,
      'floor': instance.floor,
      'timestamp': instance.timestamp.toIso8601String(),
      'isMocked': instance.isMocked,
      'isIndoor': instance.isIndoor,
    };
