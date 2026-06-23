import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'search_result.freezed.dart';
part 'search_result.g.dart';

@freezed
class SearchResult with _$SearchResult {
  const factory SearchResult({
    required String id,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    @Default(LocationType.address) LocationType type,
    @Default('') String category,
    @Default('') String osmType,
    @Default('') String osmId,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);

  const SearchResult._();

  /// Get formatted display name
  String get displayName {
    if (name.isEmpty) {
      return address;
    }
    return name;
  }

  /// Get formatted location for display
  String get displayLocation {
    final parts = <String>[];
    if (name.isNotEmpty) parts.add(name);
    if (address.isNotEmpty && address != name) parts.add(address);
    return parts.isEmpty ? 'Unknown Location' : parts.join(', ');
  }

  /// Check if this is a point of interest
  bool get isPOI => type == LocationType.poi;

  /// Check if this is a saved/favorite location
  @Default(false)
  bool get isFavorite => false;

  /// Get coordinates as a pair
  (double, double) get coordinates => (latitude, longitude);

  /// Get search relevance score (0-1)
  @Default(1.0)
  double get relevanceScore => 1.0;
}

/// Location type classification
enum LocationType {
  address,
  poi, // Point of Interest
  city,
  street,
  building,
  natural,
  highway,
  railway,
  water,
  boundary,
  unknown,
}

/// Search filters and options
class SearchOptions {
  final String query;
  final LatLng? near;
  final int limit;
  final List<LocationType>? types;
  final String? category;
  final String? country;
  final String? language;
  final bool includeGeometry;

  const SearchOptions({
    required this.query,
    this.near,
    this.limit = 10,
    this.types,
    this.category,
    this.country,
    this.language = 'en',
    this.includeGeometry = false,
  });

  /// Convert to query parameters for API
  Map<String, dynamic> toQueryParams() {
    final params = <String, dynamic>{
      'q': query,
      'limit': limit,
      'lang': language,
    };

    if (near != null) {
      params['lon'] = near!.longitude;
      params['lat'] = near!.latitude;
    }

    if (category != null) {
      params['cat'] = category;
    }

    if (country != null) {
      params['countrycode'] = country;
    }

    if (includeGeometry) {
      params['geometry'] = '1';
    }

    return params;
  }

  /// Create copy with modified parameters
  SearchOptions copyWith({
    String? query,
    LatLng? near,
    int? limit,
    List<LocationType>? types,
    String? category,
    String? country,
    String? language,
    bool? includeGeometry,
  }) {
    return SearchOptions(
      query: query ?? this.query,
      near: near ?? this.near,
      limit: limit ?? this.limit,
      types: types ?? this.types,
      category: category ?? this.category,
      country: country ?? this.country,
      language: language ?? this.language,
      includeGeometry: includeGeometry ?? this.includeGeometry,
    );
  }
}

/// Search result with additional metadata
@freezed
class SearchResultWithMetadata with _$SearchResultWithMetadata {
  const factory SearchResultWithMetadata({
    required SearchResult result,
    @Default(0.0) double distance, // Distance from search center
    @Default(0.0) double relevanceScore,
    DateTime? timestamp,
  }) = _SearchResultWithMetadata;

  factory SearchResultWithMetadata.fromJson(Map<String, dynamic> json) =>
      _$SearchResultWithMetadataFromJson(json);

  const SearchResultWithMetadata._();

  /// Get sorted results by relevance
  static List<SearchResultWithMetadata> sortByRelevance(
    List<SearchResultWithMetadata> results,
  ) {
    final sorted = List<SearchResultWithMetadata>.from(results);
    sorted.sort((a, b) => b.relevanceScore.compareTo(a.relevanceScore));
    return sorted;
  }

  /// Get sorted results by distance
  static List<SearchResultWithMetadata> sortByDistance(
    List<SearchResultWithMetadata> results,
  ) {
    final sorted = List<SearchResultWithMetadata>.from(results);
    sorted.sort((a, b) => a.distance.compareTo(b.distance));
    return sorted;
  }

  /// Filter results by type
  static List<SearchResultWithMetadata> filterByType(
    List<SearchResultWithMetadata> results,
    List<LocationType> types,
  ) {
    return results.where((result) => types.contains(result.result.type)).toList();
  }

  /// Filter results by category
  static List<SearchResultWithMetadata> filterByCategory(
    List<SearchResultWithMetadata> results,
    String category,
  ) {
    return results
        .where((result) =>
            result.result.category.toLowerCase().contains(category.toLowerCase()))
        .toList();
  }
}
