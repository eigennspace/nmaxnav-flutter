// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CurrentLocation _$CurrentLocationFromJson(Map<String, dynamic> json) {
  return _CurrentLocation.fromJson(json);
}

/// @nodoc
mixin _$CurrentLocation {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get altitude => throw _privateConstructorUsedError; // in meters
  double get accuracy => throw _privateConstructorUsedError; // in meters
  double get speed => throw _privateConstructorUsedError; // in m/s
  double get heading =>
      throw _privateConstructorUsedError; // in degrees (0-360)
  double get floor => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  bool get isMocked => throw _privateConstructorUsedError;
  bool get isIndoor => throw _privateConstructorUsedError;

  /// Serializes this CurrentLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentLocationCopyWith<CurrentLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentLocationCopyWith<$Res> {
  factory $CurrentLocationCopyWith(
          CurrentLocation value, $Res Function(CurrentLocation) then) =
      _$CurrentLocationCopyWithImpl<$Res, CurrentLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      double altitude,
      double accuracy,
      double speed,
      double heading,
      double floor,
      DateTime timestamp,
      bool isMocked,
      bool isIndoor});
}

/// @nodoc
class _$CurrentLocationCopyWithImpl<$Res, $Val extends CurrentLocation>
    implements $CurrentLocationCopyWith<$Res> {
  _$CurrentLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? altitude = null,
    Object? accuracy = null,
    Object? speed = null,
    Object? heading = null,
    Object? floor = null,
    Object? timestamp = null,
    Object? isMocked = null,
    Object? isIndoor = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      floor: null == floor
          ? _value.floor
          : floor // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isMocked: null == isMocked
          ? _value.isMocked
          : isMocked // ignore: cast_nullable_to_non_nullable
              as bool,
      isIndoor: null == isIndoor
          ? _value.isIndoor
          : isIndoor // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrentLocationImplCopyWith<$Res>
    implements $CurrentLocationCopyWith<$Res> {
  factory _$$CurrentLocationImplCopyWith(_$CurrentLocationImpl value,
          $Res Function(_$CurrentLocationImpl) then) =
      __$$CurrentLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      double altitude,
      double accuracy,
      double speed,
      double heading,
      double floor,
      DateTime timestamp,
      bool isMocked,
      bool isIndoor});
}

/// @nodoc
class __$$CurrentLocationImplCopyWithImpl<$Res>
    extends _$CurrentLocationCopyWithImpl<$Res, _$CurrentLocationImpl>
    implements _$$CurrentLocationImplCopyWith<$Res> {
  __$$CurrentLocationImplCopyWithImpl(
      _$CurrentLocationImpl _value, $Res Function(_$CurrentLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? altitude = null,
    Object? accuracy = null,
    Object? speed = null,
    Object? heading = null,
    Object? floor = null,
    Object? timestamp = null,
    Object? isMocked = null,
    Object? isIndoor = null,
  }) {
    return _then(_$CurrentLocationImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      floor: null == floor
          ? _value.floor
          : floor // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isMocked: null == isMocked
          ? _value.isMocked
          : isMocked // ignore: cast_nullable_to_non_nullable
              as bool,
      isIndoor: null == isIndoor
          ? _value.isIndoor
          : isIndoor // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentLocationImpl extends _CurrentLocation {
  const _$CurrentLocationImpl(
      {required this.latitude,
      required this.longitude,
      this.altitude = 0.0,
      this.accuracy = 0.0,
      this.speed = 0.0,
      this.heading = 0.0,
      this.floor = 0.0,
      required this.timestamp,
      this.isMocked = false,
      this.isIndoor = false})
      : super._();

  factory _$CurrentLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentLocationImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey()
  final double altitude;
// in meters
  @override
  @JsonKey()
  final double accuracy;
// in meters
  @override
  @JsonKey()
  final double speed;
// in m/s
  @override
  @JsonKey()
  final double heading;
// in degrees (0-360)
  @override
  @JsonKey()
  final double floor;
  @override
  final DateTime timestamp;
  @override
  @JsonKey()
  final bool isMocked;
  @override
  @JsonKey()
  final bool isIndoor;

  @override
  String toString() {
    return 'CurrentLocation(latitude: $latitude, longitude: $longitude, altitude: $altitude, accuracy: $accuracy, speed: $speed, heading: $heading, floor: $floor, timestamp: $timestamp, isMocked: $isMocked, isIndoor: $isIndoor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.altitude, altitude) ||
                other.altitude == altitude) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.floor, floor) || other.floor == floor) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.isMocked, isMocked) ||
                other.isMocked == isMocked) &&
            (identical(other.isIndoor, isIndoor) ||
                other.isIndoor == isIndoor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, altitude,
      accuracy, speed, heading, floor, timestamp, isMocked, isIndoor);

  /// Create a copy of CurrentLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentLocationImplCopyWith<_$CurrentLocationImpl> get copyWith =>
      __$$CurrentLocationImplCopyWithImpl<_$CurrentLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentLocationImplToJson(
      this,
    );
  }
}

abstract class _CurrentLocation extends CurrentLocation {
  const factory _CurrentLocation(
      {required final double latitude,
      required final double longitude,
      final double altitude,
      final double accuracy,
      final double speed,
      final double heading,
      final double floor,
      required final DateTime timestamp,
      final bool isMocked,
      final bool isIndoor}) = _$CurrentLocationImpl;
  const _CurrentLocation._() : super._();

  factory _CurrentLocation.fromJson(Map<String, dynamic> json) =
      _$CurrentLocationImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get altitude; // in meters
  @override
  double get accuracy; // in meters
  @override
  double get speed; // in m/s
  @override
  double get heading; // in degrees (0-360)
  @override
  double get floor;
  @override
  DateTime get timestamp;
  @override
  bool get isMocked;
  @override
  bool get isIndoor;

  /// Create a copy of CurrentLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentLocationImplCopyWith<_$CurrentLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
