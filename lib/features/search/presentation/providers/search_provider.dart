import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';   // for AppLogger.logger (returns Logger)
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/search/data/datasources/search_remote_datasource.dart';
import 'package:nmaxnav_flutter/features/search/data/datasources/search_local_datasource.dart';
import 'package:nmaxnav_flutter/features/search/data/repositories/search_repository_impl.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/domain/repositories/search_repository.dart';
import 'package:nmaxnav_flutter/shared/providers/dio_client_provider.dart';
import 'package:nmaxnav_flutter/shared/providers/database_provider.dart';
import 'package:nmaxnav_flutter/shared/providers/config_provider.dart';

/// Provider for the search repository
final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  final databaseAsync = ref.watch(appDatabaseProvider);
  final config = ref.watch(appConfigProvider);
  final database = databaseAsync.valueOrNull;
  if (database == null) throw Exception('Database not initialized');

  final remote = SearchRemoteDataSource(
    dioClient: dioClient,
    photonApiUrl: config.photonApiUrl,
    nominatimApiUrl: config.nominatimApiUrl,
    logger: AppLogger.logger,
  );
  final local = SearchLocalDataSource(
    database: database,
    logger: AppLogger.logger,
  );
  return SearchRepositoryImpl(
    remoteDataSource: remote,
    localDataSource: local,
    logger: AppLogger.logger,
  );
});

/// Search state
class SearchState {
  final String query;
  final List<SearchResult> results;
  final List<SearchResult> recentSearches;
  final List<String> suggestions;
  final bool isLoading;
  final bool isSearching;
  final String? errorMessage;
  final SearchResult? selectedResult;
  final int resultCount;

  const SearchState({
    this.query = '',
    this.results = const [],
    this.recentSearches = const [],
    this.suggestions = const [],
    this.isLoading = false,
    this.isSearching = false,
    this.errorMessage,
    this.selectedResult,
    this.resultCount = 0,
  });

  SearchState copyWith({
    String? query,
    List<SearchResult>? results,
    List<SearchResult>? recentSearches,
    List<String>? suggestions,
    bool? isLoading,
    bool? isSearching,
    String? errorMessage,
    SearchResult? selectedResult,
    int? resultCount,
    bool clearResults = false,
    bool clearSelectedResult = false,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: clearResults ? [] : (results ?? this.results),
      recentSearches: recentSearches ?? this.recentSearches,
      suggestions: suggestions ?? this.suggestions,
      isLoading: isLoading ?? this.isLoading,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage,
      selectedResult: clearSelectedResult ? null : (selectedResult ?? this.selectedResult),
      resultCount: resultCount ?? this.resultCount,
    );
  }
}

/// Search notifier
class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository _repository;
  Timer? _debounce;

  SearchNotifier(this._repository) : super(const SearchState()) {
    _loadRecentSearches();
  }

  void onQueryChanged(String query) {
    state = state.copyWith(query: query, errorMessage: null);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (query.length >= 2) {
        _performSearch(query);
        _fetchSuggestions(query);
      } else {
        state = state.copyWith(clearResults: true, suggestions: [], isSearching: false, resultCount: 0);
      }
    });
  }

  Future<void> _performSearch(String query) async {
    try {
      state = state.copyWith(isSearching: true);
      final options = SearchOptions(query: query, limit: 15, language: 'en');
      final result = await _repository.search(options);
      result.fold(
        (failure) => state = state.copyWith(isSearching: false, errorMessage: failure.message),
        (results) => state = state.copyWith(
          results: results, isSearching: false, resultCount: results.length,
          errorMessage: results.isEmpty ? 'No results found' : null,
        ),
      );
    } catch (_) {
      state = state.copyWith(isSearching: false, errorMessage: 'Search failed');
    }
  }

  Future<void> _fetchSuggestions(String query) async {
    try {
      final result = await _repository.getSuggestions(query, limit: 5);
      result.fold((_) {}, (s) {
        if (state.query == query) state = state.copyWith(suggestions: s);
      });
    } catch (_) {}
  }

  Future<void> _loadRecentSearches() async {
    try {
      final r = await _repository.getRecentSearches(limit: 10);
      r.fold((_) {}, (recent) => state = state.copyWith(recentSearches: recent));
    } catch (_) {}
  }

  void selectResult(SearchResult result) {
    state = state.copyWith(selectedResult: result);
    _repository.saveSearch(result);
  }

  void clearSelection() => state = state.copyWith(clearSelectedResult: true);

  void clearSearch() {
    state = const SearchState();
    _loadRecentSearches();
  }

  Future<void> removeRecentSearch(String id) async {
    await _repository.removeSearch(id);
    _loadRecentSearches();
  }

  Future<void> clearHistory() async {
    await _repository.clearSearchHistory();
    state = state.copyWith(recentSearches: []);
  }

  @override
  void dispose() { _debounce?.cancel(); super.dispose(); }
}

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier(ref.watch(searchRepositoryProvider));
});
