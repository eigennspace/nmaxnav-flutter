import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/database/app_database.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/domain/repositories/search_repository.dart';

/// Local data source for search using Drift database.
class SearchLocalDataSource {
  final AppDatabase _database;
  final Logger _logger;

  SearchLocalDataSource({
    required AppDatabase database,
    required Logger logger,
  })  : _database = database,
        _logger = logger;

  /// Save search result to history
  Future<void> saveSearch(SearchResult result) async {
    try {
      final searchHistory = SearchHistoryCompanion(
        query: Value(result.displayName),
        resultJson: Value(_encodeSearchResult(result)),
        locationType: Value(result.type.name),
        latitude: Value(result.latitude),
        longitude: Value(result.longitude),
      );

      await _database.insertSearchHistory(searchHistory);
      _logger.d('Search saved: ${result.displayName}');

    } catch (error) {
      _logger.e('Save search failed: $error');
      throw CacheException('Failed to save search: ${error.toString()}');
    }
  }

  /// Get recent searches from history
  Future<List<SearchResult>> getRecentSearches({int limit = 10}) async {
    try {
      final recentSearches = await _database.getRecentSearches(limit: limit);

      return recentSearches.map((searchData) {
        return _decodeSearchResult(searchData.resultJson);
      }).where((result) => result != null).cast<SearchResult>().toList();

    } catch (error) {
      _logger.e('Get recent searches failed: $error');
      throw CacheException('Failed to get recent searches: ${error.toString()}');
    }
  }

  /// Get search result by ID
  Future<SearchResult?> getSearchById(String id) async {
    try {
      final allSearches = await _database.getRecentSearches(limit: 1000);

      for (final searchData in allSearches) {
        final result = _decodeSearchResult(searchData.resultJson);
        if (result != null && result.id == id) {
          return result;
        }
      }

      return null;

    } catch (error) {
      _logger.e('Get search by ID failed: $error');
      return null;
    }
  }

  /// Clear search history
  Future<void> clearSearchHistory() async {
    try {
      await _database.clearAllSearches();
      _logger.i('Search history cleared');

    } catch (error) {
      _logger.e('Clear search history failed: $error');
      throw CacheException('Failed to clear search history: ${error.toString()}');
    }
  }

  /// Remove specific search from history
  Future<void> removeSearch(String searchId) async {
    try {
      final allSearches = await _database.getRecentSearches(limit: 1000);

      for (final searchData in allSearches) {
        final result = _decodeSearchResult(searchData.resultJson);
        if (result != null && result.id == searchId) {
          await _database.deleteSearchHistory(searchData.id);
          _logger.d('Search removed: $searchId');
          return;
        }
      }

    } catch (error) {
      _logger.e('Remove search failed: $error');
      throw CacheException('Failed to remove search: ${error.toString()}');
    }
  }

  /// Get popular/recently searched locations
  Future<List<SearchResult>> getPopularLocations({int limit = 10}) async {
    try {
      // Get all searches and count occurrences
      final allSearches = await _database.getRecentSearches(limit: 1000);

      final searchCounts = <String, int>{};
      final searchResults = <String, SearchResult>{};

      for (final searchData in allSearches) {
        final result = _decodeSearchResult(searchData.resultJson);
        if (result != null) {
          final key = result.id;
          searchCounts[key] = (searchCounts[key] ?? 0) + 1;
          searchResults[key] = result;
        }
      }

      // Sort by search count and return top results
      final sortedKeys = searchCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final popularResults = sortedKeys
          .take(limit)
          .map((entry) => searchResults[entry.key])
          .where((result) => result != null)
          .cast<SearchResult>()
          .toList();

      return popularResults;

    } catch (error) {
      _logger.e('Get popular locations failed: $error');
      throw CacheException('Failed to get popular locations: ${error.toString()}');
    }
  }

  /// Get search statistics
  Future<SearchStatsData> getSearchStats() async {
    try {
      final allSearches = await _database.getRecentSearches(limit: 10000);

      final uniqueLocations = <String>{};
      final categories = <String>[];

      for (final searchData in allSearches) {
        final result = _decodeSearchResult(searchData.resultJson);
        if (result != null) {
          uniqueLocations.add(result.id);
          if (result.category.isNotEmpty) {
            categories.add(result.category);
          }
        }
      }

      // Count category occurrences
      final categoryCounts = <String, int>{};
      for (final category in categories) {
        categoryCounts[category] = (categoryCounts[category] ?? 0) + 1;
      }

      // Sort categories by frequency
      final sortedCategories = categoryCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final mostSearchedCategories = sortedCategories
          .take(5)
          .map((entry) => entry.key)
          .toList();

      DateTime? lastSearchTime;
      if (allSearches.isNotEmpty) {
        lastSearchTime = allSearches.first.timestamp;
      }

      return SearchStatsData(
        totalSearches: allSearches.length,
        uniqueLocationsSearched: uniqueLocations.length,
        mostSearchedCategories: mostSearchedCategories,
        lastSearchTime: lastSearchTime,
        cachedQueries: 0, // Would be tracked separately
        apiQueries: allSearches.length,
      );

    } catch (error) {
      _logger.e('Get search stats failed: $error');
      throw CacheException('Failed to get search stats: ${error.toString()}');
    }
  }

  /// Helper method to encode search result to JSON
  String _encodeSearchResult(SearchResult result) {
    final encoded = {
      'id': result.id,
      'name': result.name,
      'address': result.address,
      'latitude': result.latitude,
      'longitude': result.longitude,
      'type': result.type.name,
      'category': result.category,
      'osmType': result.osmType,
      'osmId': result.osmId,
    };

    return encoded.toString();
  }

  /// Helper method to decode search result from JSON
  SearchResult? _decodeSearchResult(String json) {
    try {
      final decoded = jsonDecode(json) as Map<String, dynamic>;

      // Parse location type
      LocationType type;
      try {
        type = LocationType.values.firstWhere(
          (e) => e.name == decoded['type'],
          orElse: () => LocationType.unknown,
        );
      } catch (e) {
        type = LocationType.unknown;
      }

      return SearchResult(
        id: decoded['id'] as String? ?? '',
        name: decoded['name'] as String? ?? '',
        address: decoded['address'] as String? ?? '',
        latitude: (decoded['latitude'] as num).toDouble(),
        longitude: (decoded['longitude'] as num).toDouble(),
        type: type,
        category: decoded['category'] as String? ?? '',
        osmType: decoded['osmType'] as String? ?? '',
        osmId: decoded['osmId'] as String? ?? '',
      );

    } catch (error) {
      _logger.e('Failed to decode search result: $error');
      return null;
    }
  }
}

/// Search statistics data class
class SearchStatsData {
  final int totalSearches;
  final int uniqueLocationsSearched;
  final List<String> mostSearchedCategories;
  final DateTime? lastSearchTime;
  final int cachedQueries;
  final int apiQueries;

  const SearchStatsData({
    required this.totalSearches,
    required this.uniqueLocationsSearched,
    required this.mostSearchedCategories,
    this.lastSearchTime,
    required this.cachedQueries,
    required this.apiQueries,
  });

  /// Convert to domain SearchStats
  SearchStats toDomain() {
    return SearchStats(
      totalSearches: totalSearches,
      uniqueLocationsSearched: uniqueLocationsSearched,
      mostSearchedCategories: mostSearchedCategories,
      lastSearchTime: lastSearchTime,
      cachedQueries: cachedQueries,
      apiQueries: apiQueries,
    );
  }
}
