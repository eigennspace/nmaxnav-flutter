// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchStatsImpl _$$SearchStatsImplFromJson(Map<String, dynamic> json) =>
    _$SearchStatsImpl(
      totalSearches: (json['totalSearches'] as num).toInt(),
      uniqueLocationsSearched: (json['uniqueLocationsSearched'] as num).toInt(),
      mostSearchedCategories: (json['mostSearchedCategories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      lastSearchTime: json['lastSearchTime'] == null
          ? null
          : DateTime.parse(json['lastSearchTime'] as String),
      cachedQueries: (json['cachedQueries'] as num?)?.toInt() ?? 0,
      apiQueries: (json['apiQueries'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SearchStatsImplToJson(_$SearchStatsImpl instance) =>
    <String, dynamic>{
      'totalSearches': instance.totalSearches,
      'uniqueLocationsSearched': instance.uniqueLocationsSearched,
      'mostSearchedCategories': instance.mostSearchedCategories,
      'lastSearchTime': instance.lastSearchTime?.toIso8601String(),
      'cachedQueries': instance.cachedQueries,
      'apiQueries': instance.apiQueries,
    };
