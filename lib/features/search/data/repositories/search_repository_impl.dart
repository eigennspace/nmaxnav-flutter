import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/search/data/datasources/search_remote_datasource.dart';
import 'package:nmaxnav_flutter/features/search/data/datasources/search_local_datasource.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/domain/repositories/search_repository.dart';
import 'package:latlong2/latlong.dart';

/// Implementation of search repository.
/// Handles search operations with caching and history tracking.
class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource _remoteDataSource;
  final SearchLocalDataSource _localDataSource;
  final Logger _logger;

  final _searchCache = <String, List<SearchResult>>{};
  final _suggestionCache = <String, List<String>>{};

  SearchRepositoryImpl({
    required SearchRemoteDataSource remoteDataSource,
    required SearchLocalDataSource localDataSource,
    required Logger logger,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _logger = logger;

  @override
  Future<Result<List<SearchResult>>> search(SearchOptions options) async {
    try {
      _logger.i('Searching: ${options.query}');

      // Check cache first
      final cacheKey = _generateCacheKey(options);
      if (_searchCache.containsKey(cacheKey)) {
        final cached = _searchCache[cacheKey]!;
        _logger.d('Using cached search results');
        return Success(cached);
      }

      // Perform remote search
      final results = await _remoteDataSource.search(options);

      // Cache results
      _searchCache[cacheKey] = results;

      // Save to search history
      for (final result in results) {
        await saveSearch(result);
      }

      _logger.i('Found ${results.length} results');
      return Success(results);

    } catch (error) {
      _logger.e('Search failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<List<SearchResult>>> searchNearby({
    required LatLng center,
    double radius = 5.0,
    required String category,
    int limit = 10,
  }) async {
    try {
      _logger.i('Searching nearby: $category near $center');

      final results = await _remoteDataSource.searchNearby(
        center: center,
        radius: radius,
        category: category,
        limit: limit,
      );

      // Add distance information
      final resultsWithDistance = results.map((result) {
        final distance = _calculateDistance(
          center,
          LatLng(result.latitude, result.longitude),
        );
        return result;
      }).toList();

      _logger.i('Found ${results.length} nearby places');
      return Success(results);

    } catch (error) {
      _logger.e('Nearby search failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<List<String>>> getSuggestions(
    String query, {
    LatLng? near,
    int limit = 5,
  }) async {
    try {
      if (query.length < 2) {
        return const Success([]);
      }

      final cacheKey = '${query.toLowerCase()}_${near?.latitude}_${near?.longitude}';

      // Check cache
      if (_suggestionCache.containsKey(cacheKey)) {
        return Success(_suggestionCache[cacheKey]!);
      }

      final suggestions = await _remoteDataSource.getSuggestions(
        query,
        near: near,
        limit: limit,
      );

      // Cache suggestions
      _suggestionCache[cacheKey] = suggestions;

      return Success(suggestions);

    } catch (error) {
      _logger.e('Suggestions failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<List<SearchResult>>> getRecentSearches({int limit = 10}) async {
    try {
      final recentSearches = await _localDataSource.getRecentSearches(limit: limit);
      return Success(recentSearches);

    } catch (error) {
      _logger.e('Get recent searches failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> saveSearch(SearchResult result) async {
    try {
      await _localDataSource.saveSearch(result);
      return const Success(null);

    } catch (error) {
      _logger.e('Save search failed: $error');
      return Result.failure(CacheFailure('Failed to save search'));
    }
  }

  @override
  Future<Result<void>> clearSearchHistory() async {
    try {
      await _localDataSource.clearSearchHistory();
      return const Success(null);

    } catch (error) {
      _logger.e('Clear search history failed: $error');
      return Result.failure(CacheFailure('Failed to clear search history'));
    }
  }

  @override
  Future<Result<void>> removeSearch(String searchId) async {
    try {
      await _localDataSource.removeSearch(searchId);
      return const Success(null);

    } catch (error) {
      _logger.e('Remove search failed: $error');
      return Result.failure(CacheFailure('Failed to remove search'));
    }
  }

  @override
  Future<Result<List<SearchResult>>> getPopularLocations({int limit = 10}) async {
    try {
      final popular = await _localDataSource.getPopularLocations(limit: limit);
      return Success(popular);

    } catch (error) {
      _logger.e('Get popular locations failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<SearchResult>> reverseGeocode(LatLng coordinates) async {
    try {
      _logger.d('Reverse geocoding: $coordinates');

      final result = await _remoteDataSource.reverseGeocode(coordinates);

      return Success(result);

    } catch (error) {
      _logger.e('Reverse geocode failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<SearchResult>> getLocationDetails(String locationId) async {
    try {
      _logger.d('Getting location details: $locationId');

      // First try local cache
      final cached = await _localDataSource.getSearchById(locationId);
      if (cached != null) {
        return Success(cached);
      }

      // If not in cache, return failure (would need additional API call)
      return Result.failure(const SearchFailure('Location details not available offline'));

    } catch (error) {
      _logger.e('Get location details failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<List<SearchResult>>> searchAlongRoute({
    required List<LatLng> routePoints,
    required String category,
    double corridorWidth = 1.0,
    int limit = 20,
  }) async {
    try {
      _logger.i('Searching along route: $category');

      final results = <SearchResult>[];

      // Search at intervals along the route
      final step = (routePoints.length / 10).ceil();
      for (int i = 0; i < routePoints.length; i += step) {
        final point = routePoints[i];

        try {
          final nearbyResults = await searchNearby(
            center: point,
            radius: corridorWidth,
            category: category,
            limit: limit ~/ 5,
          );

          if (nearbyResults.isSuccess()) {
            results.addAll(nearbyResults.dataOrNull ?? []);
          }
        } catch (e) {
          _logger.w('Search along route failed at point $i: $e');
        }

        if (results.length >= limit) break;
      }

      // Remove duplicates
      final uniqueResults = <String, SearchResult>{};
      for (final result in results) {
        uniqueResults[result.id] = result;
      }

      _logger.i('Found ${uniqueResults.values.length} locations along route');
      return Success(uniqueResults.values.toList());

    } catch (error) {
      _logger.e('Search along route failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<SearchStats>> getSearchStats() async {
    try {
      final stats = await _localDataSource.getSearchStats();

      // Add cache statistics
      final cachedQueries = _searchCache.length;
      final apiQueries = stats.totalSearches - cachedQueries;

      final enhancedStats = SearchStats(
        totalSearches: stats.totalSearches,
        uniqueLocationsSearched: stats.uniqueLocationsSearched,
        mostSearchedCategories: stats.mostSearchedCategories,
        lastSearchTime: stats.lastSearchTime,
        cachedQueries: cachedQueries,
        apiQueries: apiQueries > 0 ? apiQueries : 0,
      );

      return Success(enhancedStats);

    } catch (error) {
      _logger.e('Get search stats failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  // Helper methods

  String _generateCacheKey(SearchOptions options) {
    final buffer = StringBuffer(options.query.toLowerCase());

    if (options.near != null) {
      buffer.write('_${options.near!.latitude}_${options.near!.longitude}');
    }

    if (options.types != null && options.types!.isNotEmpty) {
      buffer.write('_${options.types!.map((t) => t.name).join(',')}');
    }

    if (options.category != null) {
      buffer.write('_${options.category}');
    }

    return buffer.toString();
  }

  double _calculateDistance(LatLng point1, LatLng point2) {
    const Distance distance = Distance();
    return distance.as(LengthUnit.Kilometer, point1, point2);
  }

  void clearCache() {
    _searchCache.clear();
    _suggestionCache.clear();
    _logger.d('Search cache cleared');
  }

  void dispose() {
    clearCache();
  }
}
