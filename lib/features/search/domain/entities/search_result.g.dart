// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchResultImpl _$$SearchResultImplFromJson(Map<String, dynamic> json) =>
    _$SearchResultImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      type: $enumDecodeNullable(_$LocationTypeEnumMap, json['type']) ??
          LocationType.address,
      category: json['category'] as String? ?? '',
      osmType: json['osmType'] as String? ?? '',
      osmId: json['osmId'] as String? ?? '',
    );

Map<String, dynamic> _$$SearchResultImplToJson(_$SearchResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'type': _$LocationTypeEnumMap[instance.type]!,
      'category': instance.category,
      'osmType': instance.osmType,
      'osmId': instance.osmId,
    };

const _$LocationTypeEnumMap = {
  LocationType.address: 'address',
  LocationType.poi: 'poi',
  LocationType.city: 'city',
  LocationType.street: 'street',
  LocationType.building: 'building',
  LocationType.natural: 'natural',
  LocationType.highway: 'highway',
  LocationType.railway: 'railway',
  LocationType.water: 'water',
  LocationType.boundary: 'boundary',
  LocationType.unknown: 'unknown',
};

_$SearchResultWithMetadataImpl _$$SearchResultWithMetadataImplFromJson(
        Map<String, dynamic> json) =>
    _$SearchResultWithMetadataImpl(
      result: SearchResult.fromJson(json['result'] as Map<String, dynamic>),
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      relevanceScore: (json['relevanceScore'] as num?)?.toDouble() ?? 0.0,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$SearchResultWithMetadataImplToJson(
        _$SearchResultWithMetadataImpl instance) =>
    <String, dynamic>{
      'result': instance.result,
      'distance': instance.distance,
      'relevanceScore': instance.relevanceScore,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
