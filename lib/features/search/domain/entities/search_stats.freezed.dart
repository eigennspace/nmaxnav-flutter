// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SearchStats _$SearchStatsFromJson(Map<String, dynamic> json) {
  return _SearchStats.fromJson(json);
}

/// @nodoc
mixin _$SearchStats {
  int get totalSearches => throw _privateConstructorUsedError;
  int get uniqueLocationsSearched => throw _privateConstructorUsedError;
  List<String> get mostSearchedCategories => throw _privateConstructorUsedError;
  DateTime? get lastSearchTime => throw _privateConstructorUsedError;
  int get cachedQueries => throw _privateConstructorUsedError;
  int get apiQueries => throw _privateConstructorUsedError;

  /// Serializes this SearchStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchStatsCopyWith<SearchStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchStatsCopyWith<$Res> {
  factory $SearchStatsCopyWith(
          SearchStats value, $Res Function(SearchStats) then) =
      _$SearchStatsCopyWithImpl<$Res, SearchStats>;
  @useResult
  $Res call(
      {int totalSearches,
      int uniqueLocationsSearched,
      List<String> mostSearchedCategories,
      DateTime? lastSearchTime,
      int cachedQueries,
      int apiQueries});
}

/// @nodoc
class _$SearchStatsCopyWithImpl<$Res, $Val extends SearchStats>
    implements $SearchStatsCopyWith<$Res> {
  _$SearchStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSearches = null,
    Object? uniqueLocationsSearched = null,
    Object? mostSearchedCategories = null,
    Object? lastSearchTime = freezed,
    Object? cachedQueries = null,
    Object? apiQueries = null,
  }) {
    return _then(_value.copyWith(
      totalSearches: null == totalSearches
          ? _value.totalSearches
          : totalSearches // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueLocationsSearched: null == uniqueLocationsSearched
          ? _value.uniqueLocationsSearched
          : uniqueLocationsSearched // ignore: cast_nullable_to_non_nullable
              as int,
      mostSearchedCategories: null == mostSearchedCategories
          ? _value.mostSearchedCategories
          : mostSearchedCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastSearchTime: freezed == lastSearchTime
          ? _value.lastSearchTime
          : lastSearchTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cachedQueries: null == cachedQueries
          ? _value.cachedQueries
          : cachedQueries // ignore: cast_nullable_to_non_nullable
              as int,
      apiQueries: null == apiQueries
          ? _value.apiQueries
          : apiQueries // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SearchStatsImplCopyWith<$Res>
    implements $SearchStatsCopyWith<$Res> {
  factory _$$SearchStatsImplCopyWith(
          _$SearchStatsImpl value, $Res Function(_$SearchStatsImpl) then) =
      __$$SearchStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalSearches,
      int uniqueLocationsSearched,
      List<String> mostSearchedCategories,
      DateTime? lastSearchTime,
      int cachedQueries,
      int apiQueries});
}

/// @nodoc
class __$$SearchStatsImplCopyWithImpl<$Res>
    extends _$SearchStatsCopyWithImpl<$Res, _$SearchStatsImpl>
    implements _$$SearchStatsImplCopyWith<$Res> {
  __$$SearchStatsImplCopyWithImpl(
      _$SearchStatsImpl _value, $Res Function(_$SearchStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSearches = null,
    Object? uniqueLocationsSearched = null,
    Object? mostSearchedCategories = null,
    Object? lastSearchTime = freezed,
    Object? cachedQueries = null,
    Object? apiQueries = null,
  }) {
    return _then(_$SearchStatsImpl(
      totalSearches: null == totalSearches
          ? _value.totalSearches
          : totalSearches // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueLocationsSearched: null == uniqueLocationsSearched
          ? _value.uniqueLocationsSearched
          : uniqueLocationsSearched // ignore: cast_nullable_to_non_nullable
              as int,
      mostSearchedCategories: null == mostSearchedCategories
          ? _value._mostSearchedCategories
          : mostSearchedCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastSearchTime: freezed == lastSearchTime
          ? _value.lastSearchTime
          : lastSearchTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cachedQueries: null == cachedQueries
          ? _value.cachedQueries
          : cachedQueries // ignore: cast_nullable_to_non_nullable
              as int,
      apiQueries: null == apiQueries
          ? _value.apiQueries
          : apiQueries // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchStatsImpl extends _SearchStats {
  const _$SearchStatsImpl(
      {required this.totalSearches,
      required this.uniqueLocationsSearched,
      final List<String> mostSearchedCategories = const [],
      this.lastSearchTime,
      this.cachedQueries = 0,
      this.apiQueries = 0})
      : _mostSearchedCategories = mostSearchedCategories,
        super._();

  factory _$SearchStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchStatsImplFromJson(json);

  @override
  final int totalSearches;
  @override
  final int uniqueLocationsSearched;
  final List<String> _mostSearchedCategories;
  @override
  @JsonKey()
  List<String> get mostSearchedCategories {
    if (_mostSearchedCategories is EqualUnmodifiableListView)
      return _mostSearchedCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mostSearchedCategories);
  }

  @override
  final DateTime? lastSearchTime;
  @override
  @JsonKey()
  final int cachedQueries;
  @override
  @JsonKey()
  final int apiQueries;

  @override
  String toString() {
    return 'SearchStats(totalSearches: $totalSearches, uniqueLocationsSearched: $uniqueLocationsSearched, mostSearchedCategories: $mostSearchedCategories, lastSearchTime: $lastSearchTime, cachedQueries: $cachedQueries, apiQueries: $apiQueries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchStatsImpl &&
            (identical(other.totalSearches, totalSearches) ||
                other.totalSearches == totalSearches) &&
            (identical(
                    other.uniqueLocationsSearched, uniqueLocationsSearched) ||
                other.uniqueLocationsSearched == uniqueLocationsSearched) &&
            const DeepCollectionEquality().equals(
                other._mostSearchedCategories, _mostSearchedCategories) &&
            (identical(other.lastSearchTime, lastSearchTime) ||
                other.lastSearchTime == lastSearchTime) &&
            (identical(other.cachedQueries, cachedQueries) ||
                other.cachedQueries == cachedQueries) &&
            (identical(other.apiQueries, apiQueries) ||
                other.apiQueries == apiQueries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalSearches,
      uniqueLocationsSearched,
      const DeepCollectionEquality().hash(_mostSearchedCategories),
      lastSearchTime,
      cachedQueries,
      apiQueries);

  /// Create a copy of SearchStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchStatsImplCopyWith<_$SearchStatsImpl> get copyWith =>
      __$$SearchStatsImplCopyWithImpl<_$SearchStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchStatsImplToJson(
      this,
    );
  }
}

abstract class _SearchStats extends SearchStats {
  const factory _SearchStats(
      {required final int totalSearches,
      required final int uniqueLocationsSearched,
      final List<String> mostSearchedCategories,
      final DateTime? lastSearchTime,
      final int cachedQueries,
      final int apiQueries}) = _$SearchStatsImpl;
  const _SearchStats._() : super._();

  factory _SearchStats.fromJson(Map<String, dynamic> json) =
      _$SearchStatsImpl.fromJson;

  @override
  int get totalSearches;
  @override
  int get uniqueLocationsSearched;
  @override
  List<String> get mostSearchedCategories;
  @override
  DateTime? get lastSearchTime;
  @override
  int get cachedQueries;
  @override
  int get apiQueries;

  /// Create a copy of SearchStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchStatsImplCopyWith<_$SearchStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
