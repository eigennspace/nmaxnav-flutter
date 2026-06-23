import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_elevation.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/presentation/pages/search_page.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:nmaxnav_flutter/features/navigation/presentation/pages/route_preview_page.dart';
import 'package:nmaxnav_flutter/features/navigation/presentation/providers/route_provider.dart';
import 'package:nmaxnav_flutter/shared/widgets/navigation/app_bottom_nav.dart';

/// Home page - main navigation screen with integrated search and routing
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;
  LatLng _currentLocation = const LatLng(-6.2088, 106.8456);
  bool _isLoadingLocation = true;
  late MapController _mapController;
  double _currentZoom = 15.0;
  SearchResult? _pickedDestination;
  bool _showDestinationCard = false;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _initializeLocation();
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  Future<void> _initializeLocation() async {
    try {
      bool hasPermission = await Geolocator.checkPermission() == LocationPermission.whileInUse ||
          await Geolocator.checkPermission() == LocationPermission.always;
      if (!hasPermission) {
        final p = await Geolocator.requestPermission();
        if (p == LocationPermission.denied || p == LocationPermission.deniedForever) {
          if (mounted) setState(() => _isLoadingLocation = false);
          return;
        }
      }
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (mounted) setState(() => _isLoadingLocation = false);
        return;
      }
      final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      if (mounted) {
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
          _isLoadingLocation = false;
        });
      }
      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
      ).listen((p) {
        if (mounted) {
          setState(() {
            _currentLocation = LatLng(p.latitude, p.longitude);
            _mapController.move(_currentLocation, _currentZoom);
          });
        }
      });
    } catch (_) {
      if (mounted) setState(() => _isLoadingLocation = false);
    }
  }

  /// Open search page and handle destination selection
  Future<void> _openSearch() async {
    final result = await Navigator.of(context).push<SearchResult>(
      MaterialPageRoute(
        builder: (_) => SearchPage(
          onDestinationSelected: (result) {
            // Callback fires before pop — handle in Navigator.push result
          },
        ),
      ),
    );
    if (result != null) {
      _navigateToRoutePreview(result);
    }
  }

  /// Navigate to route preview for a selected destination
  void _navigateToRoutePreview(SearchResult destination) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoutePreviewPage(destination: destination),
      ),
    );
  }

  /// Handle long press on map - show picked destination card
  void _handleMapLongPress(LatLng position) {
    final dest = SearchResult(
      id: 'map_${position.latitude}_${position.longitude}',
      name: 'Pinned Location',
      address: '${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)}',
      latitude: position.latitude,
      longitude: position.longitude,
      type: LocationType.address,
    );
    setState(() {
      _pickedDestination = dest;
      _showDestinationCard = true;
    });
  }

  /// Quick destination chip — calculate route to saved location
  Future<void> _quickDestination(String label) async {
    // For now, use a search result with just a name and center of map
    // In production, saved favorites would be used
    final destination = SearchResult(
      id: label.toLowerCase(),
      name: label,
      address: label,
      latitude: _currentLocation.latitude + 0.01,
      longitude: _currentLocation.longitude + 0.01,
      type: LocationType.poi,
    );
    _navigateToRoutePreview(destination);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildNavigationScreen(),
          _buildFavoritesScreen(),
          _buildHistoryScreen(),
          _buildSettingsScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.surfaceContainer),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/logo.png', fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(Icons.navigation_outlined, size: 24, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text('NMax Navigator', style: AppTypography.titleLarge.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700)),
        ],
      ),
      actions: [
        IconButton(icon: const Icon(Icons.bluetooth_outlined), color: AppColors.onSurfaceVariant, onPressed: () {}),
        IconButton(icon: const Icon(Icons.settings_outlined), color: AppColors.onSurface, onPressed: () => setState(() => _currentIndex = 3)),
      ],
    );
  }

  Widget _buildNavigationScreen() {
    return Column(
      children: [
        _buildSearchSection(),
        Expanded(child: _buildNavigationContent()),
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          // Main search bar — tap to open search page
          GestureDetector(
            onTap: _openSearch,
            child: Container(
              height: AppSpacing.touchTargetMin,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: AppElevation.innerGlowBorder(),
              ),
              child: Row(
                children: [
                  const SizedBox(width: AppSpacing.lg),
                  const Icon(Icons.search_outlined, color: AppColors.onSurfaceVariant, size: 24),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      'Where to?',
                      style: AppTypography.bodyLarge.copyWith(color: AppColors.onSurfaceVariant.withOpacity(0.7)),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.mic_outlined),
                    color: AppColors.onSurfaceVariant,
                    onPressed: () {},
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Quick destination chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildQuickChip('Home', Icons.home_outlined, () => _quickDestination('Home')),
                _buildQuickChip('Work', Icons.work_outline, () => _quickDestination('Work')),
                _buildQuickChip('Gas', Icons.local_gas_station_outlined, () => _quickDestination('Gas Station')),
                _buildQuickChip('Food', Icons.restaurant_outlined, () => _quickDestination('Restaurant')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickChip(String label, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.outlineVariant, width: 1),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationContent() {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            onLongPress: (tapPos, latLng) => _handleMapLongPress(latLng),
            center: _currentLocation,
            zoom: _currentZoom,
            minZoom: 2.0,
            maxZoom: 18.0,
            interactionOptions: const InteractionOptions(flags: InteractiveFlag.all),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.nmaxnav.nmaxnav_flutter',
              maxZoom: 18,
            ),
            MarkerLayer(markers: [
              // Current location marker
              Marker(
                width: 40, height: 40,
                point: _currentLocation,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.3),
                    border: Border.all(color: AppColors.primary, width: 3),
                  ),
                  child: const Icon(Icons.navigation, color: Colors.white, size: 20),
                ),
              ),
              // Picked destination marker
              if (_pickedDestination != null)
                Marker(
                  width: 36, height: 36,
                  point: LatLng(_pickedDestination!.latitude, _pickedDestination!.longitude),
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Color(0xFFEF4444),
                    ),
                    child: const Icon(Icons.location_on, color: Colors.white, size: 20),
                  ),
                ),
            ]),
            RichAttributionWidget(
              attributions: [
                TextSourceAttribution('OpenStreetMap contributors',
                  textStyle: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant.withOpacity(0.7))),
              ],
            ),
          ],
        ),
        // Picked destination bottom card
        if (_pickedDestination != null && _showDestinationCard)
          Positioned(
            left: AppSpacing.marginEdge,
            right: AppSpacing.marginEdge,
            bottom: 160,
            child: GestureDetector(
              onTap: () {
                setState(() => _showDestinationCard = false);
                _navigateToRoutePreview(_pickedDestination!);
              },
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.containerPadding),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: AppElevation.elevatedShadow(context),
                  border: Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: const Icon(Icons.location_on, color: AppColors.primary, size: 24),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _pickedDestination!.name,
                            style: AppTypography.bodyLarge.copyWith(
                              color: AppColors.onSurface, fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _pickedDestination!.address,
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.navigation, color: Colors.white, size: 18),
                          SizedBox(width: AppSpacing.xs),
                          Text('Go', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        // Map controls
        Positioned(
          right: AppSpacing.marginEdge,
          bottom: 160,
          child: Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
              boxShadow: AppElevation.elevatedShadow(context),
            ),
            child: IconButton(
              icon: Icon(_isLoadingLocation ? Icons.hourglass_empty : Icons.my_location, size: 24),
              color: AppColors.onPrimaryContainer,
              onPressed: _isLoadingLocation ? null : () async {
                setState(() => _isLoadingLocation = true);
                try {
                  final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
                  if (mounted) {
                    setState(() {
                      _currentLocation = LatLng(pos.latitude, pos.longitude);
                      _isLoadingLocation = false;
                    });
                    _mapController.move(_currentLocation, _currentZoom);
                  }
                } catch (_) {
                  if (mounted) setState(() => _isLoadingLocation = false);
                }
              },
            ),
          ),
        ),
        Positioned(
          left: AppSpacing.marginEdge,
          bottom: 160,
          child: Column(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                  boxShadow: AppElevation.elevatedShadow(context),
                ),
                child: IconButton(
                  icon: const Icon(Icons.my_location, size: 20),
                  color: AppColors.primary,
                  onPressed: () {},
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: AppElevation.elevatedShadow(context),
                ),
                child: Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add, size: 20),
                      color: AppColors.onSurface,
                      onPressed: () => _mapController.move(_currentLocation, (_currentZoom + 1).clamp(2.0, 18.0).toDouble()),
                    ),
                    Container(height: 1, color: AppColors.outlineVariant),
                    IconButton(
                      icon: const Icon(Icons.remove, size: 20),
                      color: AppColors.onSurface,
                      onPressed: () => _mapController.move(_currentLocation, (_currentZoom - 1).clamp(2.0, 18.0).toDouble()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Row(
        children: [
          Expanded(child: _buildActionButton(Icons.favorite_border, 'Favorites', () => setState(() => _currentIndex = 1))),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(child: _buildActionButton(Icons.history_outlined, 'History', () => setState(() => _currentIndex = 2))),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(child: _buildActionButton(Icons.local_gas_station_outlined, 'Nearby', _openSearch)),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSpacing.touchTargetMin,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.outlineVariant, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(height: AppSpacing.xs),
            Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  // Placeholder tab screens

  Widget _buildFavoritesScreen() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite_border, size: 64, color: AppColors.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: AppSpacing.lg),
          Text('Favorites', style: AppTypography.titleMedium.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.sm),
          Text('Save your frequent destinations', style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant.withOpacity(0.6))),
        ],
      ),
    );
  }

  Widget _buildHistoryScreen() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history_outlined, size: 64, color: AppColors.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: AppSpacing.lg),
          Text('Ride History', style: AppTypography.titleMedium.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.sm),
          Text('Your past trips will appear here', style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant.withOpacity(0.6))),
        ],
      ),
    );
  }

  Widget _buildSettingsScreen() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.settings_outlined, size: 64, color: AppColors.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: AppSpacing.lg),
          Text('Settings', style: AppTypography.titleMedium.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
