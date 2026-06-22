// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ble_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BLEDeviceImpl _$$BLEDeviceImplFromJson(Map<String, dynamic> json) =>
    _$BLEDeviceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      rssi: (json['rssi'] as num).toInt(),
      isConnectable: json['isConnectable'] as bool? ?? false,
      isConnected: json['isConnected'] as bool? ?? false,
      isFavorite: json['isFavorite'] as bool? ?? false,
      lastConnected: json['lastConnected'] == null
          ? null
          : DateTime.parse(json['lastConnected'] as String),
      connectionCount: (json['connectionCount'] as num?)?.toInt(),
      serviceUuid: json['serviceUuid'] as String?,
    );

Map<String, dynamic> _$$BLEDeviceImplToJson(_$BLEDeviceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'rssi': instance.rssi,
      'isConnectable': instance.isConnectable,
      'isConnected': instance.isConnected,
      'isFavorite': instance.isFavorite,
      'lastConnected': instance.lastConnected?.toIso8601String(),
      'connectionCount': instance.connectionCount,
      'serviceUuid': instance.serviceUuid,
    };

_$NavigationPacketImpl _$$NavigationPacketImplFromJson(
        Map<String, dynamic> json) =>
    _$NavigationPacketImpl(
      command: json['command'] as String,
      distance: (json['distance'] as num).toDouble(),
      streetName: json['streetName'] as String? ?? '',
      turnAngle: (json['turnAngle'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$NavigationPacketImplToJson(
        _$NavigationPacketImpl instance) =>
    <String, dynamic>{
      'command': instance.command,
      'distance': instance.distance,
      'streetName': instance.streetName,
      'turnAngle': instance.turnAngle,
    };
