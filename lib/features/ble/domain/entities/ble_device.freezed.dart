// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ble_device.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BLEDevice _$BLEDeviceFromJson(Map<String, dynamic> json) {
  return _BLEDevice.fromJson(json);
}

/// @nodoc
mixin _$BLEDevice {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get rssi => throw _privateConstructorUsedError;
  bool get isConnectable => throw _privateConstructorUsedError;
  bool get isConnected => throw _privateConstructorUsedError;
  bool get isFavorite => throw _privateConstructorUsedError;
  DateTime? get lastConnected => throw _privateConstructorUsedError;
  int? get connectionCount => throw _privateConstructorUsedError;
  String? get serviceUuid => throw _privateConstructorUsedError;

  /// Serializes this BLEDevice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BLEDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BLEDeviceCopyWith<BLEDevice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BLEDeviceCopyWith<$Res> {
  factory $BLEDeviceCopyWith(BLEDevice value, $Res Function(BLEDevice) then) =
      _$BLEDeviceCopyWithImpl<$Res, BLEDevice>;
  @useResult
  $Res call(
      {String id,
      String name,
      int rssi,
      bool isConnectable,
      bool isConnected,
      bool isFavorite,
      DateTime? lastConnected,
      int? connectionCount,
      String? serviceUuid});
}

/// @nodoc
class _$BLEDeviceCopyWithImpl<$Res, $Val extends BLEDevice>
    implements $BLEDeviceCopyWith<$Res> {
  _$BLEDeviceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BLEDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? rssi = null,
    Object? isConnectable = null,
    Object? isConnected = null,
    Object? isFavorite = null,
    Object? lastConnected = freezed,
    Object? connectionCount = freezed,
    Object? serviceUuid = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      rssi: null == rssi
          ? _value.rssi
          : rssi // ignore: cast_nullable_to_non_nullable
              as int,
      isConnectable: null == isConnectable
          ? _value.isConnectable
          : isConnectable // ignore: cast_nullable_to_non_nullable
              as bool,
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      lastConnected: freezed == lastConnected
          ? _value.lastConnected
          : lastConnected // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      connectionCount: freezed == connectionCount
          ? _value.connectionCount
          : connectionCount // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceUuid: freezed == serviceUuid
          ? _value.serviceUuid
          : serviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BLEDeviceImplCopyWith<$Res>
    implements $BLEDeviceCopyWith<$Res> {
  factory _$$BLEDeviceImplCopyWith(
          _$BLEDeviceImpl value, $Res Function(_$BLEDeviceImpl) then) =
      __$$BLEDeviceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      int rssi,
      bool isConnectable,
      bool isConnected,
      bool isFavorite,
      DateTime? lastConnected,
      int? connectionCount,
      String? serviceUuid});
}

/// @nodoc
class __$$BLEDeviceImplCopyWithImpl<$Res>
    extends _$BLEDeviceCopyWithImpl<$Res, _$BLEDeviceImpl>
    implements _$$BLEDeviceImplCopyWith<$Res> {
  __$$BLEDeviceImplCopyWithImpl(
      _$BLEDeviceImpl _value, $Res Function(_$BLEDeviceImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? rssi = null,
    Object? isConnectable = null,
    Object? isConnected = null,
    Object? isFavorite = null,
    Object? lastConnected = freezed,
    Object? connectionCount = freezed,
    Object? serviceUuid = freezed,
  }) {
    return _then(_$BLEDeviceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      rssi: null == rssi
          ? _value.rssi
          : rssi // ignore: cast_nullable_to_non_nullable
              as int,
      isConnectable: null == isConnectable
          ? _value.isConnectable
          : isConnectable // ignore: cast_nullable_to_non_nullable
              as bool,
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      lastConnected: freezed == lastConnected
          ? _value.lastConnected
          : lastConnected // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      connectionCount: freezed == connectionCount
          ? _value.connectionCount
          : connectionCount // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceUuid: freezed == serviceUuid
          ? _value.serviceUuid
          : serviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BLEDeviceImpl extends _BLEDevice {
  const _$BLEDeviceImpl(
      {required this.id,
      required this.name,
      required this.rssi,
      this.isConnectable = false,
      this.isConnected = false,
      this.isFavorite = false,
      this.lastConnected,
      this.connectionCount,
      this.serviceUuid})
      : super._();

  factory _$BLEDeviceImpl.fromJson(Map<String, dynamic> json) =>
      _$$BLEDeviceImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int rssi;
  @override
  @JsonKey()
  final bool isConnectable;
  @override
  @JsonKey()
  final bool isConnected;
  @override
  @JsonKey()
  final bool isFavorite;
  @override
  final DateTime? lastConnected;
  @override
  final int? connectionCount;
  @override
  final String? serviceUuid;

  @override
  String toString() {
    return 'BLEDevice(id: $id, name: $name, rssi: $rssi, isConnectable: $isConnectable, isConnected: $isConnected, isFavorite: $isFavorite, lastConnected: $lastConnected, connectionCount: $connectionCount, serviceUuid: $serviceUuid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BLEDeviceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.rssi, rssi) || other.rssi == rssi) &&
            (identical(other.isConnectable, isConnectable) ||
                other.isConnectable == isConnectable) &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.lastConnected, lastConnected) ||
                other.lastConnected == lastConnected) &&
            (identical(other.connectionCount, connectionCount) ||
                other.connectionCount == connectionCount) &&
            (identical(other.serviceUuid, serviceUuid) ||
                other.serviceUuid == serviceUuid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, rssi, isConnectable,
      isConnected, isFavorite, lastConnected, connectionCount, serviceUuid);

  /// Create a copy of BLEDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BLEDeviceImplCopyWith<_$BLEDeviceImpl> get copyWith =>
      __$$BLEDeviceImplCopyWithImpl<_$BLEDeviceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BLEDeviceImplToJson(
      this,
    );
  }
}

abstract class _BLEDevice extends BLEDevice {
  const factory _BLEDevice(
      {required final String id,
      required final String name,
      required final int rssi,
      final bool isConnectable,
      final bool isConnected,
      final bool isFavorite,
      final DateTime? lastConnected,
      final int? connectionCount,
      final String? serviceUuid}) = _$BLEDeviceImpl;
  const _BLEDevice._() : super._();

  factory _BLEDevice.fromJson(Map<String, dynamic> json) =
      _$BLEDeviceImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get rssi;
  @override
  bool get isConnectable;
  @override
  bool get isConnected;
  @override
  bool get isFavorite;
  @override
  DateTime? get lastConnected;
  @override
  int? get connectionCount;
  @override
  String? get serviceUuid;

  /// Create a copy of BLEDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BLEDeviceImplCopyWith<_$BLEDeviceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$BLEConnectionState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BLEConnectionStateCopyWith<$Res> {
  factory $BLEConnectionStateCopyWith(
          BLEConnectionState value, $Res Function(BLEConnectionState) then) =
      _$BLEConnectionStateCopyWithImpl<$Res, BLEConnectionState>;
}

/// @nodoc
class _$BLEConnectionStateCopyWithImpl<$Res, $Val extends BLEConnectionState>
    implements $BLEConnectionStateCopyWith<$Res> {
  _$BLEConnectionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$DisconnectedImplCopyWith<$Res> {
  factory _$$DisconnectedImplCopyWith(
          _$DisconnectedImpl value, $Res Function(_$DisconnectedImpl) then) =
      __$$DisconnectedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DisconnectedImplCopyWithImpl<$Res>
    extends _$BLEConnectionStateCopyWithImpl<$Res, _$DisconnectedImpl>
    implements _$$DisconnectedImplCopyWith<$Res> {
  __$$DisconnectedImplCopyWithImpl(
      _$DisconnectedImpl _value, $Res Function(_$DisconnectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$DisconnectedImpl extends _Disconnected {
  const _$DisconnectedImpl() : super._();

  @override
  String toString() {
    return 'BLEConnectionState.disconnected()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DisconnectedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) {
    return disconnected();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) {
    return disconnected?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (disconnected != null) {
      return disconnected();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) {
    return disconnected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) {
    return disconnected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (disconnected != null) {
      return disconnected(this);
    }
    return orElse();
  }
}

abstract class _Disconnected extends BLEConnectionState {
  const factory _Disconnected() = _$DisconnectedImpl;
  const _Disconnected._() : super._();
}

/// @nodoc
abstract class _$$ConnectingImplCopyWith<$Res> {
  factory _$$ConnectingImplCopyWith(
          _$ConnectingImpl value, $Res Function(_$ConnectingImpl) then) =
      __$$ConnectingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectingImplCopyWithImpl<$Res>
    extends _$BLEConnectionStateCopyWithImpl<$Res, _$ConnectingImpl>
    implements _$$ConnectingImplCopyWith<$Res> {
  __$$ConnectingImplCopyWithImpl(
      _$ConnectingImpl _value, $Res Function(_$ConnectingImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConnectingImpl extends _Connecting {
  const _$ConnectingImpl() : super._();

  @override
  String toString() {
    return 'BLEConnectionState.connecting()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConnectingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) {
    return connecting();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) {
    return connecting?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (connecting != null) {
      return connecting();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) {
    return connecting(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) {
    return connecting?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (connecting != null) {
      return connecting(this);
    }
    return orElse();
  }
}

abstract class _Connecting extends BLEConnectionState {
  const factory _Connecting() = _$ConnectingImpl;
  const _Connecting._() : super._();
}

/// @nodoc
abstract class _$$ConnectedImplCopyWith<$Res> {
  factory _$$ConnectedImplCopyWith(
          _$ConnectedImpl value, $Res Function(_$ConnectedImpl) then) =
      __$$ConnectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String deviceId, int mtuSize});
}

/// @nodoc
class __$$ConnectedImplCopyWithImpl<$Res>
    extends _$BLEConnectionStateCopyWithImpl<$Res, _$ConnectedImpl>
    implements _$$ConnectedImplCopyWith<$Res> {
  __$$ConnectedImplCopyWithImpl(
      _$ConnectedImpl _value, $Res Function(_$ConnectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? mtuSize = null,
  }) {
    return _then(_$ConnectedImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      mtuSize: null == mtuSize
          ? _value.mtuSize
          : mtuSize // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ConnectedImpl extends _Connected {
  const _$ConnectedImpl({required this.deviceId, this.mtuSize = 0}) : super._();

  @override
  final String deviceId;
  @override
  @JsonKey()
  final int mtuSize;

  @override
  String toString() {
    return 'BLEConnectionState.connected(deviceId: $deviceId, mtuSize: $mtuSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectedImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.mtuSize, mtuSize) || other.mtuSize == mtuSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceId, mtuSize);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectedImplCopyWith<_$ConnectedImpl> get copyWith =>
      __$$ConnectedImplCopyWithImpl<_$ConnectedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) {
    return connected(deviceId, mtuSize);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) {
    return connected?.call(deviceId, mtuSize);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (connected != null) {
      return connected(deviceId, mtuSize);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) {
    return connected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) {
    return connected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (connected != null) {
      return connected(this);
    }
    return orElse();
  }
}

abstract class _Connected extends BLEConnectionState {
  const factory _Connected(
      {required final String deviceId, final int mtuSize}) = _$ConnectedImpl;
  const _Connected._() : super._();

  String get deviceId;
  int get mtuSize;

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConnectedImplCopyWith<_$ConnectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DisconnectingImplCopyWith<$Res> {
  factory _$$DisconnectingImplCopyWith(
          _$DisconnectingImpl value, $Res Function(_$DisconnectingImpl) then) =
      __$$DisconnectingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DisconnectingImplCopyWithImpl<$Res>
    extends _$BLEConnectionStateCopyWithImpl<$Res, _$DisconnectingImpl>
    implements _$$DisconnectingImplCopyWith<$Res> {
  __$$DisconnectingImplCopyWithImpl(
      _$DisconnectingImpl _value, $Res Function(_$DisconnectingImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$DisconnectingImpl extends _Disconnecting {
  const _$DisconnectingImpl() : super._();

  @override
  String toString() {
    return 'BLEConnectionState.disconnecting()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DisconnectingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) {
    return disconnecting();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) {
    return disconnecting?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (disconnecting != null) {
      return disconnecting();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) {
    return disconnecting(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) {
    return disconnecting?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (disconnecting != null) {
      return disconnecting(this);
    }
    return orElse();
  }
}

abstract class _Disconnecting extends BLEConnectionState {
  const factory _Disconnecting() = _$DisconnectingImpl;
  const _Disconnecting._() : super._();
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$BLEConnectionStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl extends _Error {
  const _$ErrorImpl({required this.message}) : super._();

  @override
  final String message;

  @override
  String toString() {
    return 'BLEConnectionState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function() connecting,
    required TResult Function(String deviceId, int mtuSize) connected,
    required TResult Function() disconnecting,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function()? connecting,
    TResult? Function(String deviceId, int mtuSize)? connected,
    TResult? Function()? disconnecting,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function()? connecting,
    TResult Function(String deviceId, int mtuSize)? connected,
    TResult Function()? disconnecting,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Disconnected value) disconnected,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_Connected value) connected,
    required TResult Function(_Disconnecting value) disconnecting,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Disconnected value)? disconnected,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_Connected value)? connected,
    TResult? Function(_Disconnecting value)? disconnecting,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Disconnected value)? disconnected,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_Connected value)? connected,
    TResult Function(_Disconnecting value)? disconnecting,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error extends BLEConnectionState {
  const factory _Error({required final String message}) = _$ErrorImpl;
  const _Error._() : super._();

  String get message;

  /// Create a copy of BLEConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NavigationPacket _$NavigationPacketFromJson(Map<String, dynamic> json) {
  return _NavigationPacket.fromJson(json);
}

/// @nodoc
mixin _$NavigationPacket {
  String get command => throw _privateConstructorUsedError;
  double get distance => throw _privateConstructorUsedError; // in kilometers
  String get streetName => throw _privateConstructorUsedError;
  int get turnAngle => throw _privateConstructorUsedError;

  /// Serializes this NavigationPacket to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NavigationPacket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavigationPacketCopyWith<NavigationPacket> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationPacketCopyWith<$Res> {
  factory $NavigationPacketCopyWith(
          NavigationPacket value, $Res Function(NavigationPacket) then) =
      _$NavigationPacketCopyWithImpl<$Res, NavigationPacket>;
  @useResult
  $Res call(
      {String command, double distance, String streetName, int turnAngle});
}

/// @nodoc
class _$NavigationPacketCopyWithImpl<$Res, $Val extends NavigationPacket>
    implements $NavigationPacketCopyWith<$Res> {
  _$NavigationPacketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationPacket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? command = null,
    Object? distance = null,
    Object? streetName = null,
    Object? turnAngle = null,
  }) {
    return _then(_value.copyWith(
      command: null == command
          ? _value.command
          : command // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      streetName: null == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String,
      turnAngle: null == turnAngle
          ? _value.turnAngle
          : turnAngle // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NavigationPacketImplCopyWith<$Res>
    implements $NavigationPacketCopyWith<$Res> {
  factory _$$NavigationPacketImplCopyWith(_$NavigationPacketImpl value,
          $Res Function(_$NavigationPacketImpl) then) =
      __$$NavigationPacketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String command, double distance, String streetName, int turnAngle});
}

/// @nodoc
class __$$NavigationPacketImplCopyWithImpl<$Res>
    extends _$NavigationPacketCopyWithImpl<$Res, _$NavigationPacketImpl>
    implements _$$NavigationPacketImplCopyWith<$Res> {
  __$$NavigationPacketImplCopyWithImpl(_$NavigationPacketImpl _value,
      $Res Function(_$NavigationPacketImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationPacket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? command = null,
    Object? distance = null,
    Object? streetName = null,
    Object? turnAngle = null,
  }) {
    return _then(_$NavigationPacketImpl(
      command: null == command
          ? _value.command
          : command // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      streetName: null == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String,
      turnAngle: null == turnAngle
          ? _value.turnAngle
          : turnAngle // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NavigationPacketImpl extends _NavigationPacket {
  const _$NavigationPacketImpl(
      {required this.command,
      required this.distance,
      this.streetName = '',
      this.turnAngle = 0})
      : super._();

  factory _$NavigationPacketImpl.fromJson(Map<String, dynamic> json) =>
      _$$NavigationPacketImplFromJson(json);

  @override
  final String command;
  @override
  final double distance;
// in kilometers
  @override
  @JsonKey()
  final String streetName;
  @override
  @JsonKey()
  final int turnAngle;

  @override
  String toString() {
    return 'NavigationPacket(command: $command, distance: $distance, streetName: $streetName, turnAngle: $turnAngle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationPacketImpl &&
            (identical(other.command, command) || other.command == command) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.streetName, streetName) ||
                other.streetName == streetName) &&
            (identical(other.turnAngle, turnAngle) ||
                other.turnAngle == turnAngle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, command, distance, streetName, turnAngle);

  /// Create a copy of NavigationPacket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationPacketImplCopyWith<_$NavigationPacketImpl> get copyWith =>
      __$$NavigationPacketImplCopyWithImpl<_$NavigationPacketImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NavigationPacketImplToJson(
      this,
    );
  }
}

abstract class _NavigationPacket extends NavigationPacket {
  const factory _NavigationPacket(
      {required final String command,
      required final double distance,
      final String streetName,
      final int turnAngle}) = _$NavigationPacketImpl;
  const _NavigationPacket._() : super._();

  factory _NavigationPacket.fromJson(Map<String, dynamic> json) =
      _$NavigationPacketImpl.fromJson;

  @override
  String get command;
  @override
  double get distance; // in kilometers
  @override
  String get streetName;
  @override
  int get turnAngle;

  /// Create a copy of NavigationPacket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationPacketImplCopyWith<_$NavigationPacketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$BLETransmissionResult {
  int get bytesSent => throw _privateConstructorUsedError;
  int get packetsSent => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int bytesSent, int packetsSent) success,
    required TResult Function(String error, int bytesSent, int packetsSent)
        failure,
    required TResult Function(int bytesSent, int packetsSent) timeout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int bytesSent, int packetsSent)? success,
    TResult? Function(String error, int bytesSent, int packetsSent)? failure,
    TResult? Function(int bytesSent, int packetsSent)? timeout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int bytesSent, int packetsSent)? success,
    TResult Function(String error, int bytesSent, int packetsSent)? failure,
    TResult Function(int bytesSent, int packetsSent)? timeout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Success value) success,
    required TResult Function(_Failure value) failure,
    required TResult Function(_Timeout value) timeout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Success value)? success,
    TResult? Function(_Failure value)? failure,
    TResult? Function(_Timeout value)? timeout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Success value)? success,
    TResult Function(_Failure value)? failure,
    TResult Function(_Timeout value)? timeout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BLETransmissionResultCopyWith<BLETransmissionResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BLETransmissionResultCopyWith<$Res> {
  factory $BLETransmissionResultCopyWith(BLETransmissionResult value,
          $Res Function(BLETransmissionResult) then) =
      _$BLETransmissionResultCopyWithImpl<$Res, BLETransmissionResult>;
  @useResult
  $Res call({int bytesSent, int packetsSent});
}

/// @nodoc
class _$BLETransmissionResultCopyWithImpl<$Res,
        $Val extends BLETransmissionResult>
    implements $BLETransmissionResultCopyWith<$Res> {
  _$BLETransmissionResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bytesSent = null,
    Object? packetsSent = null,
  }) {
    return _then(_value.copyWith(
      bytesSent: null == bytesSent
          ? _value.bytesSent
          : bytesSent // ignore: cast_nullable_to_non_nullable
              as int,
      packetsSent: null == packetsSent
          ? _value.packetsSent
          : packetsSent // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $BLETransmissionResultCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int bytesSent, int packetsSent});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$BLETransmissionResultCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bytesSent = null,
    Object? packetsSent = null,
  }) {
    return _then(_$SuccessImpl(
      bytesSent: null == bytesSent
          ? _value.bytesSent
          : bytesSent // ignore: cast_nullable_to_non_nullable
              as int,
      packetsSent: null == packetsSent
          ? _value.packetsSent
          : packetsSent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SuccessImpl extends _Success {
  const _$SuccessImpl({this.bytesSent = 0, this.packetsSent = 0}) : super._();

  @override
  @JsonKey()
  final int bytesSent;
  @override
  @JsonKey()
  final int packetsSent;

  @override
  String toString() {
    return 'BLETransmissionResult.success(bytesSent: $bytesSent, packetsSent: $packetsSent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.bytesSent, bytesSent) ||
                other.bytesSent == bytesSent) &&
            (identical(other.packetsSent, packetsSent) ||
                other.packetsSent == packetsSent));
  }

  @override
  int get hashCode => Object.hash(runtimeType, bytesSent, packetsSent);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int bytesSent, int packetsSent) success,
    required TResult Function(String error, int bytesSent, int packetsSent)
        failure,
    required TResult Function(int bytesSent, int packetsSent) timeout,
  }) {
    return success(bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int bytesSent, int packetsSent)? success,
    TResult? Function(String error, int bytesSent, int packetsSent)? failure,
    TResult? Function(int bytesSent, int packetsSent)? timeout,
  }) {
    return success?.call(bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int bytesSent, int packetsSent)? success,
    TResult Function(String error, int bytesSent, int packetsSent)? failure,
    TResult Function(int bytesSent, int packetsSent)? timeout,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(bytesSent, packetsSent);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Success value) success,
    required TResult Function(_Failure value) failure,
    required TResult Function(_Timeout value) timeout,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Success value)? success,
    TResult? Function(_Failure value)? failure,
    TResult? Function(_Timeout value)? timeout,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Success value)? success,
    TResult Function(_Failure value)? failure,
    TResult Function(_Timeout value)? timeout,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _Success extends BLETransmissionResult {
  const factory _Success({final int bytesSent, final int packetsSent}) =
      _$SuccessImpl;
  const _Success._() : super._();

  @override
  int get bytesSent;
  @override
  int get packetsSent;

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailureImplCopyWith<$Res>
    implements $BLETransmissionResultCopyWith<$Res> {
  factory _$$FailureImplCopyWith(
          _$FailureImpl value, $Res Function(_$FailureImpl) then) =
      __$$FailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String error, int bytesSent, int packetsSent});
}

/// @nodoc
class __$$FailureImplCopyWithImpl<$Res>
    extends _$BLETransmissionResultCopyWithImpl<$Res, _$FailureImpl>
    implements _$$FailureImplCopyWith<$Res> {
  __$$FailureImplCopyWithImpl(
      _$FailureImpl _value, $Res Function(_$FailureImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
    Object? bytesSent = null,
    Object? packetsSent = null,
  }) {
    return _then(_$FailureImpl(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
      bytesSent: null == bytesSent
          ? _value.bytesSent
          : bytesSent // ignore: cast_nullable_to_non_nullable
              as int,
      packetsSent: null == packetsSent
          ? _value.packetsSent
          : packetsSent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FailureImpl extends _Failure {
  const _$FailureImpl(
      {required this.error, this.bytesSent = 0, this.packetsSent = 0})
      : super._();

  @override
  final String error;
  @override
  @JsonKey()
  final int bytesSent;
  @override
  @JsonKey()
  final int packetsSent;

  @override
  String toString() {
    return 'BLETransmissionResult.failure(error: $error, bytesSent: $bytesSent, packetsSent: $packetsSent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailureImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.bytesSent, bytesSent) ||
                other.bytesSent == bytesSent) &&
            (identical(other.packetsSent, packetsSent) ||
                other.packetsSent == packetsSent));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, bytesSent, packetsSent);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      __$$FailureImplCopyWithImpl<_$FailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int bytesSent, int packetsSent) success,
    required TResult Function(String error, int bytesSent, int packetsSent)
        failure,
    required TResult Function(int bytesSent, int packetsSent) timeout,
  }) {
    return failure(error, bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int bytesSent, int packetsSent)? success,
    TResult? Function(String error, int bytesSent, int packetsSent)? failure,
    TResult? Function(int bytesSent, int packetsSent)? timeout,
  }) {
    return failure?.call(error, bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int bytesSent, int packetsSent)? success,
    TResult Function(String error, int bytesSent, int packetsSent)? failure,
    TResult Function(int bytesSent, int packetsSent)? timeout,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(error, bytesSent, packetsSent);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Success value) success,
    required TResult Function(_Failure value) failure,
    required TResult Function(_Timeout value) timeout,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Success value)? success,
    TResult? Function(_Failure value)? failure,
    TResult? Function(_Timeout value)? timeout,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Success value)? success,
    TResult Function(_Failure value)? failure,
    TResult Function(_Timeout value)? timeout,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class _Failure extends BLETransmissionResult {
  const factory _Failure(
      {required final String error,
      final int bytesSent,
      final int packetsSent}) = _$FailureImpl;
  const _Failure._() : super._();

  String get error;
  @override
  int get bytesSent;
  @override
  int get packetsSent;

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutImplCopyWith<$Res>
    implements $BLETransmissionResultCopyWith<$Res> {
  factory _$$TimeoutImplCopyWith(
          _$TimeoutImpl value, $Res Function(_$TimeoutImpl) then) =
      __$$TimeoutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int bytesSent, int packetsSent});
}

/// @nodoc
class __$$TimeoutImplCopyWithImpl<$Res>
    extends _$BLETransmissionResultCopyWithImpl<$Res, _$TimeoutImpl>
    implements _$$TimeoutImplCopyWith<$Res> {
  __$$TimeoutImplCopyWithImpl(
      _$TimeoutImpl _value, $Res Function(_$TimeoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bytesSent = null,
    Object? packetsSent = null,
  }) {
    return _then(_$TimeoutImpl(
      bytesSent: null == bytesSent
          ? _value.bytesSent
          : bytesSent // ignore: cast_nullable_to_non_nullable
              as int,
      packetsSent: null == packetsSent
          ? _value.packetsSent
          : packetsSent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$TimeoutImpl extends _Timeout {
  const _$TimeoutImpl({this.bytesSent = 0, this.packetsSent = 0}) : super._();

  @override
  @JsonKey()
  final int bytesSent;
  @override
  @JsonKey()
  final int packetsSent;

  @override
  String toString() {
    return 'BLETransmissionResult.timeout(bytesSent: $bytesSent, packetsSent: $packetsSent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeoutImpl &&
            (identical(other.bytesSent, bytesSent) ||
                other.bytesSent == bytesSent) &&
            (identical(other.packetsSent, packetsSent) ||
                other.packetsSent == packetsSent));
  }

  @override
  int get hashCode => Object.hash(runtimeType, bytesSent, packetsSent);

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeoutImplCopyWith<_$TimeoutImpl> get copyWith =>
      __$$TimeoutImplCopyWithImpl<_$TimeoutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int bytesSent, int packetsSent) success,
    required TResult Function(String error, int bytesSent, int packetsSent)
        failure,
    required TResult Function(int bytesSent, int packetsSent) timeout,
  }) {
    return timeout(bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int bytesSent, int packetsSent)? success,
    TResult? Function(String error, int bytesSent, int packetsSent)? failure,
    TResult? Function(int bytesSent, int packetsSent)? timeout,
  }) {
    return timeout?.call(bytesSent, packetsSent);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int bytesSent, int packetsSent)? success,
    TResult Function(String error, int bytesSent, int packetsSent)? failure,
    TResult Function(int bytesSent, int packetsSent)? timeout,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(bytesSent, packetsSent);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Success value) success,
    required TResult Function(_Failure value) failure,
    required TResult Function(_Timeout value) timeout,
  }) {
    return timeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Success value)? success,
    TResult? Function(_Failure value)? failure,
    TResult? Function(_Timeout value)? timeout,
  }) {
    return timeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Success value)? success,
    TResult Function(_Failure value)? failure,
    TResult Function(_Timeout value)? timeout,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(this);
    }
    return orElse();
  }
}

abstract class _Timeout extends BLETransmissionResult {
  const factory _Timeout({final int bytesSent, final int packetsSent}) =
      _$TimeoutImpl;
  const _Timeout._() : super._();

  @override
  int get bytesSent;
  @override
  int get packetsSent;

  /// Create a copy of BLETransmissionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeoutImplCopyWith<_$TimeoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
