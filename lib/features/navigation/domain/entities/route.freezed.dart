// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'route.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Route _$RouteFromJson(Map<String, dynamic> json) {
  return _Route.fromJson(json);
}

/// @nodoc
mixin _$Route {
  String get id => throw _privateConstructorUsedError;
  LatLng get startPoint => throw _privateConstructorUsedError;
  LatLng get endPoint => throw _privateConstructorUsedError;
  String get polyline =>
      throw _privateConstructorUsedError; // Encoded polyline string
  Distance get distance => throw _privateConstructorUsedError;
  RouteDuration get duration => throw _privateConstructorUsedError;
  List<NavigationInstruction> get instructions =>
      throw _privateConstructorUsedError;
  String get profile =>
      throw _privateConstructorUsedError; // 'driving', 'cycling', 'walking'
  bool get isCached => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this Route to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RouteCopyWith<Route> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouteCopyWith<$Res> {
  factory $RouteCopyWith(Route value, $Res Function(Route) then) =
      _$RouteCopyWithImpl<$Res, Route>;
  @useResult
  $Res call(
      {String id,
      LatLng startPoint,
      LatLng endPoint,
      String polyline,
      Distance distance,
      RouteDuration duration,
      List<NavigationInstruction> instructions,
      String profile,
      bool isCached,
      DateTime? createdAt,
      DateTime? expiresAt});

  $DistanceCopyWith<$Res> get distance;
  $RouteDurationCopyWith<$Res> get duration;
}

/// @nodoc
class _$RouteCopyWithImpl<$Res, $Val extends Route>
    implements $RouteCopyWith<$Res> {
  _$RouteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? startPoint = null,
    Object? endPoint = null,
    Object? polyline = null,
    Object? distance = null,
    Object? duration = null,
    Object? instructions = null,
    Object? profile = null,
    Object? isCached = null,
    Object? createdAt = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startPoint: null == startPoint
          ? _value.startPoint
          : startPoint // ignore: cast_nullable_to_non_nullable
              as LatLng,
      endPoint: null == endPoint
          ? _value.endPoint
          : endPoint // ignore: cast_nullable_to_non_nullable
              as LatLng,
      polyline: null == polyline
          ? _value.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as Distance,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as RouteDuration,
      instructions: null == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as List<NavigationInstruction>,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as String,
      isCached: null == isCached
          ? _value.isCached
          : isCached // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DistanceCopyWith<$Res> get distance {
    return $DistanceCopyWith<$Res>(_value.distance, (value) {
      return _then(_value.copyWith(distance: value) as $Val);
    });
  }

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RouteDurationCopyWith<$Res> get duration {
    return $RouteDurationCopyWith<$Res>(_value.duration, (value) {
      return _then(_value.copyWith(duration: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RouteImplCopyWith<$Res> implements $RouteCopyWith<$Res> {
  factory _$$RouteImplCopyWith(
          _$RouteImpl value, $Res Function(_$RouteImpl) then) =
      __$$RouteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      LatLng startPoint,
      LatLng endPoint,
      String polyline,
      Distance distance,
      RouteDuration duration,
      List<NavigationInstruction> instructions,
      String profile,
      bool isCached,
      DateTime? createdAt,
      DateTime? expiresAt});

  @override
  $DistanceCopyWith<$Res> get distance;
  @override
  $RouteDurationCopyWith<$Res> get duration;
}

/// @nodoc
class __$$RouteImplCopyWithImpl<$Res>
    extends _$RouteCopyWithImpl<$Res, _$RouteImpl>
    implements _$$RouteImplCopyWith<$Res> {
  __$$RouteImplCopyWithImpl(
      _$RouteImpl _value, $Res Function(_$RouteImpl) _then)
      : super(_value, _then);

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? startPoint = null,
    Object? endPoint = null,
    Object? polyline = null,
    Object? distance = null,
    Object? duration = null,
    Object? instructions = null,
    Object? profile = null,
    Object? isCached = null,
    Object? createdAt = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_$RouteImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startPoint: null == startPoint
          ? _value.startPoint
          : startPoint // ignore: cast_nullable_to_non_nullable
              as LatLng,
      endPoint: null == endPoint
          ? _value.endPoint
          : endPoint // ignore: cast_nullable_to_non_nullable
              as LatLng,
      polyline: null == polyline
          ? _value.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as Distance,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as RouteDuration,
      instructions: null == instructions
          ? _value._instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as List<NavigationInstruction>,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as String,
      isCached: null == isCached
          ? _value.isCached
          : isCached // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouteImpl extends _Route {
  const _$RouteImpl(
      {required this.id,
      required this.startPoint,
      required this.endPoint,
      required this.polyline,
      required this.distance,
      required this.duration,
      final List<NavigationInstruction> instructions = const [],
      this.profile = 'driving',
      this.isCached = false,
      this.createdAt,
      this.expiresAt})
      : _instructions = instructions,
        super._();

  factory _$RouteImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouteImplFromJson(json);

  @override
  final String id;
  @override
  final LatLng startPoint;
  @override
  final LatLng endPoint;
  @override
  final String polyline;
// Encoded polyline string
  @override
  final Distance distance;
  @override
  final RouteDuration duration;
  final List<NavigationInstruction> _instructions;
  @override
  @JsonKey()
  List<NavigationInstruction> get instructions {
    if (_instructions is EqualUnmodifiableListView) return _instructions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_instructions);
  }

  @override
  @JsonKey()
  final String profile;
// 'driving', 'cycling', 'walking'
  @override
  @JsonKey()
  final bool isCached;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? expiresAt;

  @override
  String toString() {
    return 'Route(id: $id, startPoint: $startPoint, endPoint: $endPoint, polyline: $polyline, distance: $distance, duration: $duration, instructions: $instructions, profile: $profile, isCached: $isCached, createdAt: $createdAt, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouteImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.startPoint, startPoint) ||
                other.startPoint == startPoint) &&
            (identical(other.endPoint, endPoint) ||
                other.endPoint == endPoint) &&
            (identical(other.polyline, polyline) ||
                other.polyline == polyline) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality()
                .equals(other._instructions, _instructions) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.isCached, isCached) ||
                other.isCached == isCached) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      startPoint,
      endPoint,
      polyline,
      distance,
      duration,
      const DeepCollectionEquality().hash(_instructions),
      profile,
      isCached,
      createdAt,
      expiresAt);

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouteImplCopyWith<_$RouteImpl> get copyWith =>
      __$$RouteImplCopyWithImpl<_$RouteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouteImplToJson(
      this,
    );
  }
}

abstract class _Route extends Route {
  const factory _Route(
      {required final String id,
      required final LatLng startPoint,
      required final LatLng endPoint,
      required final String polyline,
      required final Distance distance,
      required final RouteDuration duration,
      final List<NavigationInstruction> instructions,
      final String profile,
      final bool isCached,
      final DateTime? createdAt,
      final DateTime? expiresAt}) = _$RouteImpl;
  const _Route._() : super._();

  factory _Route.fromJson(Map<String, dynamic> json) = _$RouteImpl.fromJson;

  @override
  String get id;
  @override
  LatLng get startPoint;
  @override
  LatLng get endPoint;
  @override
  String get polyline; // Encoded polyline string
  @override
  Distance get distance;
  @override
  RouteDuration get duration;
  @override
  List<NavigationInstruction> get instructions;
  @override
  String get profile; // 'driving', 'cycling', 'walking'
  @override
  bool get isCached;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get expiresAt;

  /// Create a copy of Route
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouteImplCopyWith<_$RouteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Distance _$DistanceFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'meters':
      return DistanceMeters.fromJson(json);
    case 'kilometers':
      return DistanceKilometers.fromJson(json);
    case 'miles':
      return DistanceMiles.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'Distance',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$Distance {
  num get value => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) meters,
    required TResult Function(double value) kilometers,
    required TResult Function(double value) miles,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? meters,
    TResult? Function(double value)? kilometers,
    TResult? Function(double value)? miles,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? meters,
    TResult Function(double value)? kilometers,
    TResult Function(double value)? miles,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DistanceMeters value) meters,
    required TResult Function(DistanceKilometers value) kilometers,
    required TResult Function(DistanceMiles value) miles,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DistanceMeters value)? meters,
    TResult? Function(DistanceKilometers value)? kilometers,
    TResult? Function(DistanceMiles value)? miles,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DistanceMeters value)? meters,
    TResult Function(DistanceKilometers value)? kilometers,
    TResult Function(DistanceMiles value)? miles,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this Distance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DistanceCopyWith<$Res> {
  factory $DistanceCopyWith(Distance value, $Res Function(Distance) then) =
      _$DistanceCopyWithImpl<$Res, Distance>;
}

/// @nodoc
class _$DistanceCopyWithImpl<$Res, $Val extends Distance>
    implements $DistanceCopyWith<$Res> {
  _$DistanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$DistanceMetersImplCopyWith<$Res> {
  factory _$$DistanceMetersImplCopyWith(_$DistanceMetersImpl value,
          $Res Function(_$DistanceMetersImpl) then) =
      __$$DistanceMetersImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int value});
}

/// @nodoc
class __$$DistanceMetersImplCopyWithImpl<$Res>
    extends _$DistanceCopyWithImpl<$Res, _$DistanceMetersImpl>
    implements _$$DistanceMetersImplCopyWith<$Res> {
  __$$DistanceMetersImplCopyWithImpl(
      _$DistanceMetersImpl _value, $Res Function(_$DistanceMetersImpl) _then)
      : super(_value, _then);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DistanceMetersImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DistanceMetersImpl extends DistanceMeters {
  const _$DistanceMetersImpl({required this.value, final String? $type})
      : $type = $type ?? 'meters',
        super._();

  factory _$DistanceMetersImpl.fromJson(Map<String, dynamic> json) =>
      _$$DistanceMetersImplFromJson(json);

  @override
  final int value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Distance.meters(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DistanceMetersImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DistanceMetersImplCopyWith<_$DistanceMetersImpl> get copyWith =>
      __$$DistanceMetersImplCopyWithImpl<_$DistanceMetersImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) meters,
    required TResult Function(double value) kilometers,
    required TResult Function(double value) miles,
  }) {
    return meters(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? meters,
    TResult? Function(double value)? kilometers,
    TResult? Function(double value)? miles,
  }) {
    return meters?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? meters,
    TResult Function(double value)? kilometers,
    TResult Function(double value)? miles,
    required TResult orElse(),
  }) {
    if (meters != null) {
      return meters(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DistanceMeters value) meters,
    required TResult Function(DistanceKilometers value) kilometers,
    required TResult Function(DistanceMiles value) miles,
  }) {
    return meters(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DistanceMeters value)? meters,
    TResult? Function(DistanceKilometers value)? kilometers,
    TResult? Function(DistanceMiles value)? miles,
  }) {
    return meters?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DistanceMeters value)? meters,
    TResult Function(DistanceKilometers value)? kilometers,
    TResult Function(DistanceMiles value)? miles,
    required TResult orElse(),
  }) {
    if (meters != null) {
      return meters(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DistanceMetersImplToJson(
      this,
    );
  }
}

abstract class DistanceMeters extends Distance {
  const factory DistanceMeters({required final int value}) =
      _$DistanceMetersImpl;
  const DistanceMeters._() : super._();

  factory DistanceMeters.fromJson(Map<String, dynamic> json) =
      _$DistanceMetersImpl.fromJson;

  @override
  int get value;

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DistanceMetersImplCopyWith<_$DistanceMetersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DistanceKilometersImplCopyWith<$Res> {
  factory _$$DistanceKilometersImplCopyWith(_$DistanceKilometersImpl value,
          $Res Function(_$DistanceKilometersImpl) then) =
      __$$DistanceKilometersImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double value});
}

/// @nodoc
class __$$DistanceKilometersImplCopyWithImpl<$Res>
    extends _$DistanceCopyWithImpl<$Res, _$DistanceKilometersImpl>
    implements _$$DistanceKilometersImplCopyWith<$Res> {
  __$$DistanceKilometersImplCopyWithImpl(_$DistanceKilometersImpl _value,
      $Res Function(_$DistanceKilometersImpl) _then)
      : super(_value, _then);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DistanceKilometersImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DistanceKilometersImpl extends DistanceKilometers {
  const _$DistanceKilometersImpl({required this.value, final String? $type})
      : $type = $type ?? 'kilometers',
        super._();

  factory _$DistanceKilometersImpl.fromJson(Map<String, dynamic> json) =>
      _$$DistanceKilometersImplFromJson(json);

  @override
  final double value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Distance.kilometers(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DistanceKilometersImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DistanceKilometersImplCopyWith<_$DistanceKilometersImpl> get copyWith =>
      __$$DistanceKilometersImplCopyWithImpl<_$DistanceKilometersImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) meters,
    required TResult Function(double value) kilometers,
    required TResult Function(double value) miles,
  }) {
    return kilometers(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? meters,
    TResult? Function(double value)? kilometers,
    TResult? Function(double value)? miles,
  }) {
    return kilometers?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? meters,
    TResult Function(double value)? kilometers,
    TResult Function(double value)? miles,
    required TResult orElse(),
  }) {
    if (kilometers != null) {
      return kilometers(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DistanceMeters value) meters,
    required TResult Function(DistanceKilometers value) kilometers,
    required TResult Function(DistanceMiles value) miles,
  }) {
    return kilometers(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DistanceMeters value)? meters,
    TResult? Function(DistanceKilometers value)? kilometers,
    TResult? Function(DistanceMiles value)? miles,
  }) {
    return kilometers?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DistanceMeters value)? meters,
    TResult Function(DistanceKilometers value)? kilometers,
    TResult Function(DistanceMiles value)? miles,
    required TResult orElse(),
  }) {
    if (kilometers != null) {
      return kilometers(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DistanceKilometersImplToJson(
      this,
    );
  }
}

abstract class DistanceKilometers extends Distance {
  const factory DistanceKilometers({required final double value}) =
      _$DistanceKilometersImpl;
  const DistanceKilometers._() : super._();

  factory DistanceKilometers.fromJson(Map<String, dynamic> json) =
      _$DistanceKilometersImpl.fromJson;

  @override
  double get value;

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DistanceKilometersImplCopyWith<_$DistanceKilometersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DistanceMilesImplCopyWith<$Res> {
  factory _$$DistanceMilesImplCopyWith(
          _$DistanceMilesImpl value, $Res Function(_$DistanceMilesImpl) then) =
      __$$DistanceMilesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double value});
}

/// @nodoc
class __$$DistanceMilesImplCopyWithImpl<$Res>
    extends _$DistanceCopyWithImpl<$Res, _$DistanceMilesImpl>
    implements _$$DistanceMilesImplCopyWith<$Res> {
  __$$DistanceMilesImplCopyWithImpl(
      _$DistanceMilesImpl _value, $Res Function(_$DistanceMilesImpl) _then)
      : super(_value, _then);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DistanceMilesImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DistanceMilesImpl extends DistanceMiles {
  const _$DistanceMilesImpl({required this.value, final String? $type})
      : $type = $type ?? 'miles',
        super._();

  factory _$DistanceMilesImpl.fromJson(Map<String, dynamic> json) =>
      _$$DistanceMilesImplFromJson(json);

  @override
  final double value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Distance.miles(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DistanceMilesImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DistanceMilesImplCopyWith<_$DistanceMilesImpl> get copyWith =>
      __$$DistanceMilesImplCopyWithImpl<_$DistanceMilesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) meters,
    required TResult Function(double value) kilometers,
    required TResult Function(double value) miles,
  }) {
    return miles(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? meters,
    TResult? Function(double value)? kilometers,
    TResult? Function(double value)? miles,
  }) {
    return miles?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? meters,
    TResult Function(double value)? kilometers,
    TResult Function(double value)? miles,
    required TResult orElse(),
  }) {
    if (miles != null) {
      return miles(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DistanceMeters value) meters,
    required TResult Function(DistanceKilometers value) kilometers,
    required TResult Function(DistanceMiles value) miles,
  }) {
    return miles(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DistanceMeters value)? meters,
    TResult? Function(DistanceKilometers value)? kilometers,
    TResult? Function(DistanceMiles value)? miles,
  }) {
    return miles?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DistanceMeters value)? meters,
    TResult Function(DistanceKilometers value)? kilometers,
    TResult Function(DistanceMiles value)? miles,
    required TResult orElse(),
  }) {
    if (miles != null) {
      return miles(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DistanceMilesImplToJson(
      this,
    );
  }
}

abstract class DistanceMiles extends Distance {
  const factory DistanceMiles({required final double value}) =
      _$DistanceMilesImpl;
  const DistanceMiles._() : super._();

  factory DistanceMiles.fromJson(Map<String, dynamic> json) =
      _$DistanceMilesImpl.fromJson;

  @override
  double get value;

  /// Create a copy of Distance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DistanceMilesImplCopyWith<_$DistanceMilesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RouteDuration _$RouteDurationFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'seconds':
      return DurationSeconds.fromJson(json);
    case 'minutes':
      return DurationMinutes.fromJson(json);
    case 'hours':
      return DurationHours.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'RouteDuration',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$RouteDuration {
  num get value => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) seconds,
    required TResult Function(int value) minutes,
    required TResult Function(double value) hours,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? seconds,
    TResult? Function(int value)? minutes,
    TResult? Function(double value)? hours,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? seconds,
    TResult Function(int value)? minutes,
    TResult Function(double value)? hours,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DurationSeconds value) seconds,
    required TResult Function(DurationMinutes value) minutes,
    required TResult Function(DurationHours value) hours,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DurationSeconds value)? seconds,
    TResult? Function(DurationMinutes value)? minutes,
    TResult? Function(DurationHours value)? hours,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DurationSeconds value)? seconds,
    TResult Function(DurationMinutes value)? minutes,
    TResult Function(DurationHours value)? hours,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this RouteDuration to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouteDurationCopyWith<$Res> {
  factory $RouteDurationCopyWith(
          RouteDuration value, $Res Function(RouteDuration) then) =
      _$RouteDurationCopyWithImpl<$Res, RouteDuration>;
}

/// @nodoc
class _$RouteDurationCopyWithImpl<$Res, $Val extends RouteDuration>
    implements $RouteDurationCopyWith<$Res> {
  _$RouteDurationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$DurationSecondsImplCopyWith<$Res> {
  factory _$$DurationSecondsImplCopyWith(_$DurationSecondsImpl value,
          $Res Function(_$DurationSecondsImpl) then) =
      __$$DurationSecondsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int value});
}

/// @nodoc
class __$$DurationSecondsImplCopyWithImpl<$Res>
    extends _$RouteDurationCopyWithImpl<$Res, _$DurationSecondsImpl>
    implements _$$DurationSecondsImplCopyWith<$Res> {
  __$$DurationSecondsImplCopyWithImpl(
      _$DurationSecondsImpl _value, $Res Function(_$DurationSecondsImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DurationSecondsImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DurationSecondsImpl extends DurationSeconds {
  const _$DurationSecondsImpl({required this.value, final String? $type})
      : $type = $type ?? 'seconds',
        super._();

  factory _$DurationSecondsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DurationSecondsImplFromJson(json);

  @override
  final int value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'RouteDuration.seconds(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DurationSecondsImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DurationSecondsImplCopyWith<_$DurationSecondsImpl> get copyWith =>
      __$$DurationSecondsImplCopyWithImpl<_$DurationSecondsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) seconds,
    required TResult Function(int value) minutes,
    required TResult Function(double value) hours,
  }) {
    return seconds(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? seconds,
    TResult? Function(int value)? minutes,
    TResult? Function(double value)? hours,
  }) {
    return seconds?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? seconds,
    TResult Function(int value)? minutes,
    TResult Function(double value)? hours,
    required TResult orElse(),
  }) {
    if (seconds != null) {
      return seconds(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DurationSeconds value) seconds,
    required TResult Function(DurationMinutes value) minutes,
    required TResult Function(DurationHours value) hours,
  }) {
    return seconds(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DurationSeconds value)? seconds,
    TResult? Function(DurationMinutes value)? minutes,
    TResult? Function(DurationHours value)? hours,
  }) {
    return seconds?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DurationSeconds value)? seconds,
    TResult Function(DurationMinutes value)? minutes,
    TResult Function(DurationHours value)? hours,
    required TResult orElse(),
  }) {
    if (seconds != null) {
      return seconds(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DurationSecondsImplToJson(
      this,
    );
  }
}

abstract class DurationSeconds extends RouteDuration {
  const factory DurationSeconds({required final int value}) =
      _$DurationSecondsImpl;
  const DurationSeconds._() : super._();

  factory DurationSeconds.fromJson(Map<String, dynamic> json) =
      _$DurationSecondsImpl.fromJson;

  @override
  int get value;

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DurationSecondsImplCopyWith<_$DurationSecondsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DurationMinutesImplCopyWith<$Res> {
  factory _$$DurationMinutesImplCopyWith(_$DurationMinutesImpl value,
          $Res Function(_$DurationMinutesImpl) then) =
      __$$DurationMinutesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int value});
}

/// @nodoc
class __$$DurationMinutesImplCopyWithImpl<$Res>
    extends _$RouteDurationCopyWithImpl<$Res, _$DurationMinutesImpl>
    implements _$$DurationMinutesImplCopyWith<$Res> {
  __$$DurationMinutesImplCopyWithImpl(
      _$DurationMinutesImpl _value, $Res Function(_$DurationMinutesImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DurationMinutesImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DurationMinutesImpl extends DurationMinutes {
  const _$DurationMinutesImpl({required this.value, final String? $type})
      : $type = $type ?? 'minutes',
        super._();

  factory _$DurationMinutesImpl.fromJson(Map<String, dynamic> json) =>
      _$$DurationMinutesImplFromJson(json);

  @override
  final int value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'RouteDuration.minutes(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DurationMinutesImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DurationMinutesImplCopyWith<_$DurationMinutesImpl> get copyWith =>
      __$$DurationMinutesImplCopyWithImpl<_$DurationMinutesImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) seconds,
    required TResult Function(int value) minutes,
    required TResult Function(double value) hours,
  }) {
    return minutes(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? seconds,
    TResult? Function(int value)? minutes,
    TResult? Function(double value)? hours,
  }) {
    return minutes?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? seconds,
    TResult Function(int value)? minutes,
    TResult Function(double value)? hours,
    required TResult orElse(),
  }) {
    if (minutes != null) {
      return minutes(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DurationSeconds value) seconds,
    required TResult Function(DurationMinutes value) minutes,
    required TResult Function(DurationHours value) hours,
  }) {
    return minutes(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DurationSeconds value)? seconds,
    TResult? Function(DurationMinutes value)? minutes,
    TResult? Function(DurationHours value)? hours,
  }) {
    return minutes?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DurationSeconds value)? seconds,
    TResult Function(DurationMinutes value)? minutes,
    TResult Function(DurationHours value)? hours,
    required TResult orElse(),
  }) {
    if (minutes != null) {
      return minutes(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DurationMinutesImplToJson(
      this,
    );
  }
}

abstract class DurationMinutes extends RouteDuration {
  const factory DurationMinutes({required final int value}) =
      _$DurationMinutesImpl;
  const DurationMinutes._() : super._();

  factory DurationMinutes.fromJson(Map<String, dynamic> json) =
      _$DurationMinutesImpl.fromJson;

  @override
  int get value;

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DurationMinutesImplCopyWith<_$DurationMinutesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DurationHoursImplCopyWith<$Res> {
  factory _$$DurationHoursImplCopyWith(
          _$DurationHoursImpl value, $Res Function(_$DurationHoursImpl) then) =
      __$$DurationHoursImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double value});
}

/// @nodoc
class __$$DurationHoursImplCopyWithImpl<$Res>
    extends _$RouteDurationCopyWithImpl<$Res, _$DurationHoursImpl>
    implements _$$DurationHoursImplCopyWith<$Res> {
  __$$DurationHoursImplCopyWithImpl(
      _$DurationHoursImpl _value, $Res Function(_$DurationHoursImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$DurationHoursImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DurationHoursImpl extends DurationHours {
  const _$DurationHoursImpl({required this.value, final String? $type})
      : $type = $type ?? 'hours',
        super._();

  factory _$DurationHoursImpl.fromJson(Map<String, dynamic> json) =>
      _$$DurationHoursImplFromJson(json);

  @override
  final double value;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'RouteDuration.hours(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DurationHoursImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DurationHoursImplCopyWith<_$DurationHoursImpl> get copyWith =>
      __$$DurationHoursImplCopyWithImpl<_$DurationHoursImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int value) seconds,
    required TResult Function(int value) minutes,
    required TResult Function(double value) hours,
  }) {
    return hours(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int value)? seconds,
    TResult? Function(int value)? minutes,
    TResult? Function(double value)? hours,
  }) {
    return hours?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int value)? seconds,
    TResult Function(int value)? minutes,
    TResult Function(double value)? hours,
    required TResult orElse(),
  }) {
    if (hours != null) {
      return hours(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DurationSeconds value) seconds,
    required TResult Function(DurationMinutes value) minutes,
    required TResult Function(DurationHours value) hours,
  }) {
    return hours(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DurationSeconds value)? seconds,
    TResult? Function(DurationMinutes value)? minutes,
    TResult? Function(DurationHours value)? hours,
  }) {
    return hours?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DurationSeconds value)? seconds,
    TResult Function(DurationMinutes value)? minutes,
    TResult Function(DurationHours value)? hours,
    required TResult orElse(),
  }) {
    if (hours != null) {
      return hours(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DurationHoursImplToJson(
      this,
    );
  }
}

abstract class DurationHours extends RouteDuration {
  const factory DurationHours({required final double value}) =
      _$DurationHoursImpl;
  const DurationHours._() : super._();

  factory DurationHours.fromJson(Map<String, dynamic> json) =
      _$DurationHoursImpl.fromJson;

  @override
  double get value;

  /// Create a copy of RouteDuration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DurationHoursImplCopyWith<_$DurationHoursImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NavigationInstruction _$NavigationInstructionFromJson(
    Map<String, dynamic> json) {
  return _NavigationInstruction.fromJson(json);
}

/// @nodoc
mixin _$NavigationInstruction {
  String get action =>
      throw _privateConstructorUsedError; // 'turn left', 'straight', 'u-turn', etc.
  double get distance =>
      throw _privateConstructorUsedError; // Distance to this instruction in km
  RouteDuration get duration =>
      throw _privateConstructorUsedError; // Time to this instruction
  LatLng get position =>
      throw _privateConstructorUsedError; // Position where this instruction occurs
  String get streetName =>
      throw _privateConstructorUsedError; // Name of the street
  int get turnAngle =>
      throw _privateConstructorUsedError; // Turn angle in degrees
  int get stepIndex =>
      throw _privateConstructorUsedError; // Index in the route steps
  bool get isDeparture => throw _privateConstructorUsedError;
  bool get isArrival => throw _privateConstructorUsedError;

  /// Serializes this NavigationInstruction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavigationInstructionCopyWith<NavigationInstruction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationInstructionCopyWith<$Res> {
  factory $NavigationInstructionCopyWith(NavigationInstruction value,
          $Res Function(NavigationInstruction) then) =
      _$NavigationInstructionCopyWithImpl<$Res, NavigationInstruction>;
  @useResult
  $Res call(
      {String action,
      double distance,
      RouteDuration duration,
      LatLng position,
      String streetName,
      int turnAngle,
      int stepIndex,
      bool isDeparture,
      bool isArrival});

  $RouteDurationCopyWith<$Res> get duration;
}

/// @nodoc
class _$NavigationInstructionCopyWithImpl<$Res,
        $Val extends NavigationInstruction>
    implements $NavigationInstructionCopyWith<$Res> {
  _$NavigationInstructionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? action = null,
    Object? distance = null,
    Object? duration = null,
    Object? position = null,
    Object? streetName = null,
    Object? turnAngle = null,
    Object? stepIndex = null,
    Object? isDeparture = null,
    Object? isArrival = null,
  }) {
    return _then(_value.copyWith(
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as RouteDuration,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as LatLng,
      streetName: null == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String,
      turnAngle: null == turnAngle
          ? _value.turnAngle
          : turnAngle // ignore: cast_nullable_to_non_nullable
              as int,
      stepIndex: null == stepIndex
          ? _value.stepIndex
          : stepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isDeparture: null == isDeparture
          ? _value.isDeparture
          : isDeparture // ignore: cast_nullable_to_non_nullable
              as bool,
      isArrival: null == isArrival
          ? _value.isArrival
          : isArrival // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RouteDurationCopyWith<$Res> get duration {
    return $RouteDurationCopyWith<$Res>(_value.duration, (value) {
      return _then(_value.copyWith(duration: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NavigationInstructionImplCopyWith<$Res>
    implements $NavigationInstructionCopyWith<$Res> {
  factory _$$NavigationInstructionImplCopyWith(
          _$NavigationInstructionImpl value,
          $Res Function(_$NavigationInstructionImpl) then) =
      __$$NavigationInstructionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String action,
      double distance,
      RouteDuration duration,
      LatLng position,
      String streetName,
      int turnAngle,
      int stepIndex,
      bool isDeparture,
      bool isArrival});

  @override
  $RouteDurationCopyWith<$Res> get duration;
}

/// @nodoc
class __$$NavigationInstructionImplCopyWithImpl<$Res>
    extends _$NavigationInstructionCopyWithImpl<$Res,
        _$NavigationInstructionImpl>
    implements _$$NavigationInstructionImplCopyWith<$Res> {
  __$$NavigationInstructionImplCopyWithImpl(_$NavigationInstructionImpl _value,
      $Res Function(_$NavigationInstructionImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? action = null,
    Object? distance = null,
    Object? duration = null,
    Object? position = null,
    Object? streetName = null,
    Object? turnAngle = null,
    Object? stepIndex = null,
    Object? isDeparture = null,
    Object? isArrival = null,
  }) {
    return _then(_$NavigationInstructionImpl(
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as RouteDuration,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as LatLng,
      streetName: null == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String,
      turnAngle: null == turnAngle
          ? _value.turnAngle
          : turnAngle // ignore: cast_nullable_to_non_nullable
              as int,
      stepIndex: null == stepIndex
          ? _value.stepIndex
          : stepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isDeparture: null == isDeparture
          ? _value.isDeparture
          : isDeparture // ignore: cast_nullable_to_non_nullable
              as bool,
      isArrival: null == isArrival
          ? _value.isArrival
          : isArrival // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NavigationInstructionImpl extends _NavigationInstruction {
  const _$NavigationInstructionImpl(
      {required this.action,
      required this.distance,
      required this.duration,
      required this.position,
      this.streetName = '',
      this.turnAngle = 0,
      this.stepIndex = 0,
      this.isDeparture = false,
      this.isArrival = false})
      : super._();

  factory _$NavigationInstructionImpl.fromJson(Map<String, dynamic> json) =>
      _$$NavigationInstructionImplFromJson(json);

  @override
  final String action;
// 'turn left', 'straight', 'u-turn', etc.
  @override
  final double distance;
// Distance to this instruction in km
  @override
  final RouteDuration duration;
// Time to this instruction
  @override
  final LatLng position;
// Position where this instruction occurs
  @override
  @JsonKey()
  final String streetName;
// Name of the street
  @override
  @JsonKey()
  final int turnAngle;
// Turn angle in degrees
  @override
  @JsonKey()
  final int stepIndex;
// Index in the route steps
  @override
  @JsonKey()
  final bool isDeparture;
  @override
  @JsonKey()
  final bool isArrival;

  @override
  String toString() {
    return 'NavigationInstruction(action: $action, distance: $distance, duration: $duration, position: $position, streetName: $streetName, turnAngle: $turnAngle, stepIndex: $stepIndex, isDeparture: $isDeparture, isArrival: $isArrival)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationInstructionImpl &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.streetName, streetName) ||
                other.streetName == streetName) &&
            (identical(other.turnAngle, turnAngle) ||
                other.turnAngle == turnAngle) &&
            (identical(other.stepIndex, stepIndex) ||
                other.stepIndex == stepIndex) &&
            (identical(other.isDeparture, isDeparture) ||
                other.isDeparture == isDeparture) &&
            (identical(other.isArrival, isArrival) ||
                other.isArrival == isArrival));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, distance, duration,
      position, streetName, turnAngle, stepIndex, isDeparture, isArrival);

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationInstructionImplCopyWith<_$NavigationInstructionImpl>
      get copyWith => __$$NavigationInstructionImplCopyWithImpl<
          _$NavigationInstructionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NavigationInstructionImplToJson(
      this,
    );
  }
}

abstract class _NavigationInstruction extends NavigationInstruction {
  const factory _NavigationInstruction(
      {required final String action,
      required final double distance,
      required final RouteDuration duration,
      required final LatLng position,
      final String streetName,
      final int turnAngle,
      final int stepIndex,
      final bool isDeparture,
      final bool isArrival}) = _$NavigationInstructionImpl;
  const _NavigationInstruction._() : super._();

  factory _NavigationInstruction.fromJson(Map<String, dynamic> json) =
      _$NavigationInstructionImpl.fromJson;

  @override
  String get action; // 'turn left', 'straight', 'u-turn', etc.
  @override
  double get distance; // Distance to this instruction in km
  @override
  RouteDuration get duration; // Time to this instruction
  @override
  LatLng get position; // Position where this instruction occurs
  @override
  String get streetName; // Name of the street
  @override
  int get turnAngle; // Turn angle in degrees
  @override
  int get stepIndex; // Index in the route steps
  @override
  bool get isDeparture;
  @override
  bool get isArrival;

  /// Create a copy of NavigationInstruction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationInstructionImplCopyWith<_$NavigationInstructionImpl>
      get copyWith => throw _privateConstructorUsedError;
}
