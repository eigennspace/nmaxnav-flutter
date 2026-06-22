// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) {
  return _SearchResult.fromJson(json);
}

/// @nodoc
mixin _$SearchResult {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  LocationType get type => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get osmType => throw _privateConstructorUsedError;
  String get osmId => throw _privateConstructorUsedError;

  /// Serializes this SearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultCopyWith<SearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultCopyWith<$Res> {
  factory $SearchResultCopyWith(
          SearchResult value, $Res Function(SearchResult) then) =
      _$SearchResultCopyWithImpl<$Res, SearchResult>;
  @useResult
  $Res call(
      {String id,
      String name,
      String address,
      double latitude,
      double longitude,
      LocationType type,
      String category,
      String osmType,
      String osmId});
}

/// @nodoc
class _$SearchResultCopyWithImpl<$Res, $Val extends SearchResult>
    implements $SearchResultCopyWith<$Res> {
  _$SearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? type = null,
    Object? category = null,
    Object? osmType = null,
    Object? osmId = null,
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
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LocationType,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      osmType: null == osmType
          ? _value.osmType
          : osmType // ignore: cast_nullable_to_non_nullable
              as String,
      osmId: null == osmId
          ? _value.osmId
          : osmId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SearchResultImplCopyWith<$Res>
    implements $SearchResultCopyWith<$Res> {
  factory _$$SearchResultImplCopyWith(
          _$SearchResultImpl value, $Res Function(_$SearchResultImpl) then) =
      __$$SearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String address,
      double latitude,
      double longitude,
      LocationType type,
      String category,
      String osmType,
      String osmId});
}

/// @nodoc
class __$$SearchResultImplCopyWithImpl<$Res>
    extends _$SearchResultCopyWithImpl<$Res, _$SearchResultImpl>
    implements _$$SearchResultImplCopyWith<$Res> {
  __$$SearchResultImplCopyWithImpl(
      _$SearchResultImpl _value, $Res Function(_$SearchResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? type = null,
    Object? category = null,
    Object? osmType = null,
    Object? osmId = null,
  }) {
    return _then(_$SearchResultImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LocationType,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      osmType: null == osmType
          ? _value.osmType
          : osmType // ignore: cast_nullable_to_non_nullable
              as String,
      osmId: null == osmId
          ? _value.osmId
          : osmId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchResultImpl extends _SearchResult {
  const _$SearchResultImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.latitude,
      required this.longitude,
      this.type = LocationType.address,
      this.category = '',
      this.osmType = '',
      this.osmId = ''})
      : super._();

  factory _$SearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String address;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey()
  final LocationType type;
  @override
  @JsonKey()
  final String category;
  @override
  @JsonKey()
  final String osmType;
  @override
  @JsonKey()
  final String osmId;

  @override
  String toString() {
    return 'SearchResult(id: $id, name: $name, address: $address, latitude: $latitude, longitude: $longitude, type: $type, category: $category, osmType: $osmType, osmId: $osmId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.osmType, osmType) || other.osmType == osmType) &&
            (identical(other.osmId, osmId) || other.osmId == osmId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, address, latitude,
      longitude, type, category, osmType, osmId);

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      __$$SearchResultImplCopyWithImpl<_$SearchResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultImplToJson(
      this,
    );
  }
}

abstract class _SearchResult extends SearchResult {
  const factory _SearchResult(
      {required final String id,
      required final String name,
      required final String address,
      required final double latitude,
      required final double longitude,
      final LocationType type,
      final String category,
      final String osmType,
      final String osmId}) = _$SearchResultImpl;
  const _SearchResult._() : super._();

  factory _SearchResult.fromJson(Map<String, dynamic> json) =
      _$SearchResultImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get address;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  LocationType get type;
  @override
  String get category;
  @override
  String get osmType;
  @override
  String get osmId;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SearchResultWithMetadata _$SearchResultWithMetadataFromJson(
    Map<String, dynamic> json) {
  return _SearchResultWithMetadata.fromJson(json);
}

/// @nodoc
mixin _$SearchResultWithMetadata {
  SearchResult get result => throw _privateConstructorUsedError;
  double get distance =>
      throw _privateConstructorUsedError; // Distance from search center
  double get relevanceScore => throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this SearchResultWithMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultWithMetadataCopyWith<SearchResultWithMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultWithMetadataCopyWith<$Res> {
  factory $SearchResultWithMetadataCopyWith(SearchResultWithMetadata value,
          $Res Function(SearchResultWithMetadata) then) =
      _$SearchResultWithMetadataCopyWithImpl<$Res, SearchResultWithMetadata>;
  @useResult
  $Res call(
      {SearchResult result,
      double distance,
      double relevanceScore,
      DateTime? timestamp});

  $SearchResultCopyWith<$Res> get result;
}

/// @nodoc
class _$SearchResultWithMetadataCopyWithImpl<$Res,
        $Val extends SearchResultWithMetadata>
    implements $SearchResultWithMetadataCopyWith<$Res> {
  _$SearchResultWithMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? distance = null,
    Object? relevanceScore = null,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as SearchResult,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      relevanceScore: null == relevanceScore
          ? _value.relevanceScore
          : relevanceScore // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SearchResultCopyWith<$Res> get result {
    return $SearchResultCopyWith<$Res>(_value.result, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SearchResultWithMetadataImplCopyWith<$Res>
    implements $SearchResultWithMetadataCopyWith<$Res> {
  factory _$$SearchResultWithMetadataImplCopyWith(
          _$SearchResultWithMetadataImpl value,
          $Res Function(_$SearchResultWithMetadataImpl) then) =
      __$$SearchResultWithMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SearchResult result,
      double distance,
      double relevanceScore,
      DateTime? timestamp});

  @override
  $SearchResultCopyWith<$Res> get result;
}

/// @nodoc
class __$$SearchResultWithMetadataImplCopyWithImpl<$Res>
    extends _$SearchResultWithMetadataCopyWithImpl<$Res,
        _$SearchResultWithMetadataImpl>
    implements _$$SearchResultWithMetadataImplCopyWith<$Res> {
  __$$SearchResultWithMetadataImplCopyWithImpl(
      _$SearchResultWithMetadataImpl _value,
      $Res Function(_$SearchResultWithMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? distance = null,
    Object? relevanceScore = null,
    Object? timestamp = freezed,
  }) {
    return _then(_$SearchResultWithMetadataImpl(
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as SearchResult,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      relevanceScore: null == relevanceScore
          ? _value.relevanceScore
          : relevanceScore // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchResultWithMetadataImpl extends _SearchResultWithMetadata {
  const _$SearchResultWithMetadataImpl(
      {required this.result,
      this.distance = 0.0,
      this.relevanceScore = 0.0,
      this.timestamp})
      : super._();

  factory _$SearchResultWithMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultWithMetadataImplFromJson(json);

  @override
  final SearchResult result;
  @override
  @JsonKey()
  final double distance;
// Distance from search center
  @override
  @JsonKey()
  final double relevanceScore;
  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'SearchResultWithMetadata(result: $result, distance: $distance, relevanceScore: $relevanceScore, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultWithMetadataImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.relevanceScore, relevanceScore) ||
                other.relevanceScore == relevanceScore) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, result, distance, relevanceScore, timestamp);

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultWithMetadataImplCopyWith<_$SearchResultWithMetadataImpl>
      get copyWith => __$$SearchResultWithMetadataImplCopyWithImpl<
          _$SearchResultWithMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultWithMetadataImplToJson(
      this,
    );
  }
}

abstract class _SearchResultWithMetadata extends SearchResultWithMetadata {
  const factory _SearchResultWithMetadata(
      {required final SearchResult result,
      final double distance,
      final double relevanceScore,
      final DateTime? timestamp}) = _$SearchResultWithMetadataImpl;
  const _SearchResultWithMetadata._() : super._();

  factory _SearchResultWithMetadata.fromJson(Map<String, dynamic> json) =
      _$SearchResultWithMetadataImpl.fromJson;

  @override
  SearchResult get result;
  @override
  double get distance; // Distance from search center
  @override
  double get relevanceScore;
  @override
  DateTime? get timestamp;

  /// Create a copy of SearchResultWithMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultWithMetadataImplCopyWith<_$SearchResultWithMetadataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
