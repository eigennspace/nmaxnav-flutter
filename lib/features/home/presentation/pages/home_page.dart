import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_elevation.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_theme.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/shared/widgets/navigation/app_bottom_nav.dart';

/// Home page - main navigation screen
/// Matches the design from home-screen.png
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;
  LatLng _currentLocation = LatLng(-6.2088, 106.8456); // Default: Jakarta
  bool _isLoadingLocation = true;
  late MapController _mapController;
  double _currentZoom = 15.0;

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
      // Check location permission first
      bool hasPermission = await Geolocator.checkPermission() == LocationPermission.whileInUse ||
                        await Geolocator.checkPermission() == LocationPermission.always;

      if (!hasPermission) {
        // Request permission if not granted
        LocationPermission permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
          setState(() {
            _isLoadingLocation = false;
          });
          return;
        }
      }

      // Check if location service is enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _isLoadingLocation = false;
        });
        return;
      }

      // Get current location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
        _isLoadingLocation = false;
      });

      // Listen to location updates
      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((Position position) {
        if (mounted) {
          setState(() {
            _currentLocation = LatLng(position.latitude, position.longitude);
            // Move map to new location
            _mapController.move(
              _currentLocation,
              _currentZoom,
            );
          });
        }
      });
    } catch (e) {
      print('Error getting location: $e');
      setState(() {
        _isLoadingLocation = false;
      });
    }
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
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  /// Build app bar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          // App logo/icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainer,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                'assets/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.navigation_outlined,
                    size: 24,
                    color: AppColors.primary,
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          // App name
          Text(
            'NMax Navigator',
            style: AppTypography.titleLarge.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        // BLE connection status
        _buildBLEStatusButton(),

        // Settings button
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          color: AppColors.onSurface,
          onPressed: () {
            // Navigate to settings
          },
        ),
      ],
    );
  }

  /// Build BLE status button
  Widget _buildBLEStatusButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: IconButton(
        icon: const Icon(Icons.bluetooth_outlined),
        color: AppColors.onSurfaceVariant,
        onPressed: () {
          // Show BLE connection dialog
        },
      ),
    );
  }

  /// Build navigation screen (main screen)
  Widget _buildNavigationScreen() {
    return Column(
      children: [
        // Search bar section
        _buildSearchSection(),

        // Map and navigation content
        Expanded(
          child: _buildNavigationContent(),
        ),

        // Quick action buttons
        _buildQuickActions(),
      ],
    );
  }

  /// Build search section
  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          // Main search bar
          Container(
            height: AppSpacing.touchTargetMin,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: AppElevation.innerGlowBorder(),
            ),
            child: Row(
              children: [
                const SizedBox(width: AppSpacing.lg),

                // Search icon
                Icon(
                  Icons.search_outlined,
                  color: AppColors.onSurfaceVariant,
                  size: 24,
                ),

                const SizedBox(width: AppSpacing.md),

                // Search text field
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Where to?',
                      hintStyle: AppTypography.bodyLarge.copyWith(
                        color: AppColors.onSurfaceVariant.withOpacity(0.7),
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.onSurface,
                    ),
                    onSubmitted: (query) {
                      // Handle search
                    },
                  ),
                ),

                // Voice search button
                IconButton(
                  icon: const Icon(Icons.mic_outlined),
                  color: AppColors.onSurfaceVariant,
                  onPressed: () {
                    // Handle voice search
                  },
                ),

                const SizedBox(width: AppSpacing.sm),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // Recent searches / quick destinations row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildQuickDestination('Home', Icons.home_outlined),
                _buildQuickDestination('Work', Icons.work_outline),
                _buildQuickDestination('Gas', Icons.local_gas_station_outlined),
                _buildQuickDestination('Food', Icons.restaurant_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build quick destination chip
  Widget _buildQuickDestination(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.sm),
      child: InkWell(
        onTap: () {
          // Handle quick destination selection
        },
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: AppColors.outlineVariant,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build navigation content (map + current location info)
  Widget _buildNavigationContent() {
    return Stack(
      children: [
        // Map view
        _buildMapView(),

        // Current location info overlay (only show when actively navigating)
        // Positioned(
        //   top: AppSpacing.marginEdge,
        //   left: AppSpacing.marginEdge,
        //   right: AppSpacing.marginEdge,
        //   child: _buildNavigationCard(),
        // ),

        // Current location button
        Positioned(
          right: AppSpacing.marginEdge,
          bottom: 160,
          child: _buildCurrentLocationButton(),
        ),

        // Zoom controls
        Positioned(
          left: AppSpacing.marginEdge,
          bottom: 160,
          child: _buildMapControls(),
        ),
      ],
    );
  }

  /// Build map view
  Widget _buildMapView() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        center: _currentLocation,
        zoom: _currentZoom,
        minZoom: 2.0,
        maxZoom: 18.0,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all,
        ),
      ),
      children: [
        // OpenStreetMap tile layer
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.nmaxnav.nmaxnav_flutter',
          maxZoom: 18,
        ),
        // Current location marker
        MarkerLayer(
          markers: [
            Marker(
              width: 40,
              height: 40,
              point: _currentLocation,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(0.3),
                  border: Border.all(
                    color: AppColors.primary,
                    width: 3,
                  ),
                ),
                child: Icon(
                  Icons.navigation,
                  color: AppColors.onPrimary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        // Copyright notice
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              textStyle: AppTypography.labelSmall.copyWith(
                color: AppColors.onSurfaceVariant.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Build navigation instruction card
  Widget _buildNavigationCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.glassSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: AppElevation.innerGlowBorder(),
        boxShadow: AppElevation.glassmorphicShadow(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Navigation instruction
          Row(
            children: [
              // Turn icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Icon(
                  Icons.turn_left,
                  color: AppColors.primary,
                  size: 32,
                ),
              ),

              const SizedBox(width: AppSpacing.lg),

              // Instruction text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Turn left in 200m',
                      style: AppTypography.navigationInstruction.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'onto Main Street',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // ETA and distance info
          Row(
            children: [
              // ETA
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '15 min',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: AppSpacing.xl),

              // Distance
              Row(
                children: [
                  Icon(
                    Icons.straighten,
                    size: 16,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '5.2 km',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Current speed
              Row(
                children: [
                  Icon(
                    Icons.speed,
                    size: 16,
                    color: AppColors.tertiary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '45 km/h',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.tertiary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build map controls
  Widget _buildMapControls() {
    return Column(
      children: [
        // Current location button
        Container(
          width: AppSpacing.mapButtonSize,
          height: AppSpacing.mapButtonSize,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            shape: BoxShape.circle,
            boxShadow: AppElevation.elevatedShadow(context),
          ),
          child: IconButton(
            icon: const Icon(Icons.my_location, size: 20),
            color: AppColors.primary,
            onPressed: () {
              // Center on current location
            },
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Zoom controls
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
                onPressed: () {
                  // Zoom in
                },
              ),
              Container(
                height: 1,
                color: AppColors.outlineVariant,
              ),
              IconButton(
                icon: const Icon(Icons.remove, size: 20),
                color: AppColors.onSurface,
                onPressed: () {
                  // Zoom out
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build current location button
  Widget _buildCurrentLocationButton() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        shape: BoxShape.circle,
        boxShadow: AppElevation.elevatedShadow(context),
      ),
      child: IconButton(
        icon: Icon(
          _isLoadingLocation ? Icons.hourglass_empty : Icons.my_location,
          size: 24,
        ),
        color: AppColors.onPrimaryContainer,
        onPressed: _isLoadingLocation ? null : () async {
          // Re-center on current location
          await _getCurrentLocation();
        },
      ),
    );
  }

  /// Get current location
  Future<void> _getCurrentLocation() async {
    try {
      setState(() {
        _isLoadingLocation = true;
      });

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (mounted) {
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
          _isLoadingLocation = false;
        });

        // Move map to current location
        await _mapController.move(_currentLocation, _currentZoom);
      }
    } catch (e) {
      print('Error getting current location: $e');
      if (mounted) {
        setState(() {
          _isLoadingLocation = false;
        });
      }
    }
  }

  /// Build quick action buttons
  Widget _buildQuickActions() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: Icons.favorite_border,
              label: 'Favorites',
              onTap: () {
                setState(() {
                  _currentIndex = 1; // Switch to favorites
                });
              },
            ),
          ),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: _buildActionButton(
              icon: Icons.history_outlined,
              label: 'History',
              onTap: () {
                setState(() {
                  _currentIndex = 2; // Switch to history
                });
              },
            ),
          ),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: _buildActionButton(
              icon: Icons.local_gas_station_outlined,
              label: 'Nearby',
              onTap: () {
                // Show nearby places
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Build action button
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSpacing.touchTargetMin,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: AppColors.outlineVariant,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 24,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build favorites screen
  Widget _buildFavoritesScreen() {
    return Center(
      child: Text(
        'Favorites',
        style: AppTypography.titleLarge.copyWith(
          color: AppColors.onSurface,
        ),
      ),
    );
  }

  /// Build history screen
  Widget _buildHistoryScreen() {
    return Center(
      child: Text(
        'Ride History',
        style: AppTypography.titleLarge.copyWith(
          color: AppColors.onSurface,
        ),
      ),
    );
  }

  /// Build settings screen
  Widget _buildSettingsScreen() {
    return Center(
      child: Text(
        'Settings',
        style: AppTypography.titleLarge.copyWith(
          color: AppColors.onSurface,
        ),
      ),
    );
  }
}
