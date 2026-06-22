import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:latlong2/latlong.dart';

/// Repository for search operations.
abstract class SearchRepository {
  /// Search for locations by query
  Future<Result<List<SearchResult>>> search(SearchOptions options);

  /// Search for locations near a point
  Future<Result<List<SearchResult>>> searchNearby({
    required LatLng center,
    double radius = 5.0, // in km
    required String category,
    int limit = 10,
  });

  /// Get search suggestions (autocomplete)
  Future<Result<List<String>>> getSuggestions(
    String query, {
    LatLng? near,
    int limit = 5,
  });

  /// Get recent searches
  Future<Result<List<SearchResult>>> getRecentSearches({int limit = 10});

  /// Save search to history
  Future<Result<void>> saveSearch(SearchResult result);

  /// Clear search history
  Future<Result<void>> clearSearchHistory();

  /// Remove specific search from history
  Future<Result<void>> removeSearch(String searchId);

  /// Get popular/recent locations
  Future<Result<List<SearchResult>>> getPopularLocations({int limit = 10});

  /// Reverse geocode (coordinates to address)
  Future<Result<SearchResult>> reverseGeocode(LatLng coordinates);

  /// Get detailed information about a location
  Future<Result<SearchResult>> getLocationDetails(String locationId);

  /// Search along a route (find points of interest along route)
  Future<Result<List<SearchResult>>> searchAlongRoute({
    required List<LatLng> routePoints,
    required String category,
    double corridorWidth = 1.0, // km
    int limit = 20,
  });

  /// Get search statistics
  Future<Result<SearchStats>> getSearchStats();
}

/// Search statistics for analytics
class SearchStats {
  final int totalSearches;
  final int uniqueLocationsSearched;
  final List<String> mostSearchedCategories;
  final DateTime? lastSearchTime;
  final int cachedQueries;
  final int apiQueries;

  const SearchStats({
    required this.totalSearches,
    required this.uniqueLocationsSearched,
    required this.mostSearchedCategories,
    this.lastSearchTime,
    required this.cachedQueries,
    required this.apiQueries,
  });

  /// Get cache hit rate (0-1)
  double get cacheHitRate {
    final total = cachedQueries + apiQueries;
    if (total == 0) return 0.0;
    return cachedQueries / total;
  }

  @override
  String toString() {
    return 'SearchStats('
        'total: $totalSearches, '
        'unique: $uniqueLocationsSearched, '
        'categories: ${mostSearchedCategories.take(3).join(', ')}, '
        'cache_rate: ${(cacheHitRate * 100).toStringAsFixed(1)}%'
        ')';
  }
}
