import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/navigation/data/datasources/navigation_remote_datasource.dart';
import 'package:nmaxnav_flutter/features/navigation/data/datasources/navigation_local_datasource.dart';
import 'package:nmaxnav_flutter/features/navigation/data/repositories/navigation_repository_impl.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/repositories/navigation_repository.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/domain/repositories/search_repository.dart';
import 'package:nmaxnav_flutter/shared/providers/dio_client_provider.dart';
import 'package:nmaxnav_flutter/shared/providers/database_provider.dart';
import 'package:nmaxnav_flutter/shared/providers/config_provider.dart';
import 'package:nmaxnav_flutter/features/search/presentation/providers/search_provider.dart';
import 'package:latlong2/latlong.dart';

/// Provider for navigation repository — Logger is from package:logger
final navigationRepositoryProvider = Provider<NavigationRepository>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  final databaseAsync = ref.watch(appDatabaseProvider);
  final config = ref.watch(appConfigProvider);
  final database = databaseAsync.valueOrNull;
  if (database == null) throw Exception('Database not initialized');

  final remote = NavigationRemoteDataSource(
    dioClient: dioClient,
    baseUrl: config.osrmBaseUrl,
    logger: AppLogger.logger, // ✓ correct Logger type
  );
  final local = NavigationLocalDataSource(
    database: database,
    logger: AppLogger.logger, // ✓ correct Logger type
  );
  return NavigationRepositoryImpl(
    remoteDataSource: remote,
    localDataSource: local,
    dioClient: dioClient,
    logger: AppLogger.logger, // ✓ correct Logger type
  );
});

/// Route state
class RouteState {
  final Route? route;
  final List<Route> alternativeRoutes;
  final bool isLoading;
  final String? errorMessage;
  final bool isNavigating;
  final LatLng? currentPosition;
  final NavigationInstruction? currentInstruction;
  final double currentSpeed;
  final double remainingDistance;
  final Duration? eta;
  final SearchResult? selectedDestination;
  final bool isLoadingDestination;

  const RouteState({
    this.route,
    this.alternativeRoutes = const [],
    this.isLoading = false,
    this.errorMessage,
    this.isNavigating = false,
    this.currentPosition,
    this.currentInstruction,
    this.currentSpeed = 0,
    this.remainingDistance = 0.0,
    this.eta,
    this.selectedDestination,
    this.isLoadingDestination = false,
  });

  RouteState copyWith({
    Route? route,
    List<Route>? alternativeRoutes,
    bool? isLoading,
    String? errorMessage,
    bool? isNavigating,
    LatLng? currentPosition,
    NavigationInstruction? currentInstruction,
    double? currentSpeed,
    double? remainingDistance,
    Duration? eta,
    SearchResult? selectedDestination,
    bool? isLoadingDestination,
    bool clearRoute = false,
    bool clearDestination = false,
  }) {
    return RouteState(
      route: clearRoute ? null : (route ?? this.route),
      alternativeRoutes: alternativeRoutes ?? this.alternativeRoutes,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isNavigating: isNavigating ?? this.isNavigating,
      currentPosition: currentPosition ?? this.currentPosition,
      currentInstruction: currentInstruction ?? this.currentInstruction,
      currentSpeed: currentSpeed ?? this.currentSpeed,
      remainingDistance: remainingDistance ?? this.remainingDistance,
      eta: eta ?? this.eta,
      selectedDestination: clearDestination ? null : (selectedDestination ?? this.selectedDestination),
      isLoadingDestination: isLoadingDestination ?? this.isLoadingDestination,
    );
  }
}

/// Route notifier
class RouteNotifier extends StateNotifier<RouteState> {
  final NavigationRepository _repository;
  final SearchRepository _searchRepository;

  RouteNotifier(this._repository, this._searchRepository) : super(const RouteState());

  Future<void> calculateRoute({
    required LatLng start,
    required LatLng end,
    RouteOptions? options,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await _repository.calculateRoute(
        start: start,
        end: end,
        options: options ?? const RouteOptions(),
      );
      result.fold(
        (f) => state = state.copyWith(isLoading: false, errorMessage: f.message),
        (r) => state = state.copyWith(route: r, isLoading: false),
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, errorMessage: 'Route calculation failed');
    }
  }

  void startNavigation() {
    if (state.route == null) return;
    state = state.copyWith(isNavigating: true, currentPosition: state.route!.startPoint);
  }

  void stopNavigation() {
    state = state.copyWith(
      isNavigating: false, clearRoute: true, currentPosition: null,
      currentInstruction: null, currentSpeed: 0, remainingDistance: 0,
    );
  }

  Future<void> updatePosition(LatLng position) async {
    if (!state.isNavigating || state.route == null) return;
    state = state.copyWith(currentPosition: position);
    final instr = await _repository.getCurrentInstruction(route: state.route!, currentPosition: position);
    instr.fold((_) {}, (i) { if (i != null) state = state.copyWith(currentInstruction: i); });
    final dist = await _repository.calculateRemainingDistance(route: state.route!, currentPosition: position);
    dist.fold((_) {}, (d) => state = state.copyWith(remainingDistance: d));
  }

  void updateSpeed(double speed) => state = state.copyWith(currentSpeed: speed);
  void clearRoute() => state = const RouteState();
  List<NavigationInstruction> get instructions => state.route?.instructions ?? [];

  Future<void> setDestinationFromMap(LatLng point) async {
    state = state.copyWith(isLoadingDestination: true, errorMessage: null);
    try {
      final result = await _searchRepository.reverseGeocode(point);
      result.fold(
        (f) => state = state.copyWith(
          isLoadingDestination: false,
          errorMessage: f.message,
        ),
        (r) => state = state.copyWith(
          selectedDestination: r,
          isLoadingDestination: false,
        ),
      );
    } catch (_) {
      // Fallback: create unnamed SearchResult when reverse geocode fails
      final fallback = SearchResult(
        id: 'map_${point.latitude}_${point.longitude}',
        name: 'Pinned Location',
        address: '${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)}',
        latitude: point.latitude,
        longitude: point.longitude,
        type: LocationType.address,
      );
      state = state.copyWith(
        selectedDestination: fallback,
        isLoadingDestination: false,
      );
    }
  }

  void clearDestination() {
    state = state.copyWith(clearDestination: true);
  }
}

final routeProvider = StateNotifierProvider<RouteNotifier, RouteState>((ref) {
  return RouteNotifier(
    ref.watch(navigationRepositoryProvider),
    ref.watch(searchRepositoryProvider),
  );
});
