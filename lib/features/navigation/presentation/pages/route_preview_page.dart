import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_elevation.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart' as nav;
import 'package:nmaxnav_flutter/features/navigation/presentation/providers/route_provider.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/shared/widgets/navigation/navigation_instruction_card.dart';
import 'package:geolocator/geolocator.dart';

/// Shows the calculated route on a map with info and a start button
class RoutePreviewPage extends ConsumerStatefulWidget {
  final SearchResult destination;

  const RoutePreviewPage({super.key, required this.destination});

  @override
  ConsumerState<RoutePreviewPage> createState() => _RoutePreviewPageState();
}

class _RoutePreviewPageState extends ConsumerState<RoutePreviewPage> {
  late final MapController _mapController;
  LatLng? _currentLocation;
  bool _locationReady = false;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _getLocationAndCalculate();
  }

  Future<void> _getLocationAndCalculate() async {
    // Start with destination as initial center
    final destLatLng = LatLng(widget.destination.latitude, widget.destination.longitude);

    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }
      if (await Geolocator.isLocationServiceEnabled()) {
        final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        _currentLocation = LatLng(pos.latitude, pos.longitude);
      }
    } catch (_) {}

    setState(() => _locationReady = true);

    // If we have current location, calculate route from there
    // Otherwise calculate from destination (one-way navigation)
    final startPoint = _currentLocation ?? destLatLng;
    final endPoint = destLatLng;

    ref.read(routeProvider.notifier).calculateRoute(
      start: startPoint,
      end: endPoint,
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(routeProvider);
    final route = state.route;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Map area
            Expanded(child: _buildMap(state, route)),

            // Bottom info panel
            _buildBottomPanel(state),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(RouteState state, nav.Route? route) {
    return Stack(
      children: [
        // Map
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
          initialCenter: LatLng(widget.destination.latitude, widget.destination.longitude),
            initialZoom: 14,
            interactionOptions: const InteractionOptions(flags: InteractiveFlag.all),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.nmaxnav.nmaxnav_flutter',
            ),
            if (route != null)
              PolylineLayer(polylines: [
                Polyline(
                  points: route.decodePolyline(route.polyline),
                  color: AppColors.primaryContainer,
                  strokeWidth: 5,
                ),
              ]),
            MarkerLayer(markers: [
              // Start marker
              Marker(
                width: 36, height: 36,
                point: _currentLocation ?? LatLng(widget.destination.latitude, widget.destination.longitude),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xFF22C55E),
                  ),
                  child: const Icon(Icons.my_location, color: Colors.white, size: 20),
                ),
              ),
              // End marker
              Marker(
                width: 36, height: 36,
                point: LatLng(widget.destination.latitude, widget.destination.longitude),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xFFEF4444),
                  ),
                  child: const Icon(Icons.location_on, color: Colors.white, size: 20),
                ),
              ),
            ]),
          ],
        ),

        // Loading skeleton
        if (state.isLoading)
          Container(
            color: AppColors.surface,
            child: Column(
              children: [
                // Map skeleton area
                Expanded(
                  child: Container(
                    color: AppColors.surfaceContainerLow,
                    child: _buildRouteLoadingSkeleton(tileCount: 4),
                  ),
                ),
                // Bottom panel skeleton
                Container(
                  padding: const EdgeInsets.all(AppSpacing.containerPadding),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        // Destination row skeleton
                        Row(
                          children: [
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 16, width: 150,
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceContainerHigh,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  Container(
                                    height: 12, width: 100,
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceContainerHigh,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Stats skeleton
                        Row(
                          children: [
                            _buildSkeletonStat(80),
                            const SizedBox(width: AppSpacing.xl),
                            _buildSkeletonStat(60),
                            const Spacer(),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Button skeleton
                        Container(
                          height: AppSpacing.touchTargetMin,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

        // Back button
        Positioned(
          top: 8, left: AppSpacing.marginEdge,
          child: Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, size: 22),
              color: AppColors.onSurface,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),

        // Destination label
        Positioned(
          top: 8, right: AppSpacing.marginEdge,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Text(
              widget.destination.name,
              style: AppTypography.bodySmall.copyWith(color: AppColors.onSurface),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomPanel(RouteState state) {
    final route = state.route;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3))),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Destination info
            Row(
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(Icons.location_on, color: AppColors.primary, size: 22),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.destination.name,
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.onSurface, fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                      ),
                      Text(widget.destination.address,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            // Route stats
            if (route != null)
            Row(
              children: [
                _buildStatItem(Icons.straighten, route.distance.formatted(), AppColors.secondary),
                const SizedBox(width: AppSpacing.xl),
                _buildStatItem(Icons.access_time, route.duration.formatted(), AppColors.secondary),
                const Spacer(),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            // Error message
            if (state.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Text(state.errorMessage!,
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
                ),
              ),

            // Start navigation button
            SizedBox(
              width: double.infinity,
              height: AppSpacing.touchTargetMin,
              child: ElevatedButton(
                onPressed: route == null
                    ? null
                    : () {
                        ref.read(routeProvider.notifier).startNavigation();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => _NavigationActivePage(destination: widget.destination),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  textStyle: AppTypography.buttonLarge,
                ),
                child: const Text('Start Navigation'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.labelMedium.copyWith(color: color)),
      ],
    );
  }
}

/// Active navigation page (embedded here to avoid circular imports)
class _NavigationActivePage extends ConsumerStatefulWidget {
  final SearchResult? destination;

  const _NavigationActivePage({Key? key, this.destination}) : super(key: key);

  @override
  ConsumerState<_NavigationActivePage> createState() => _NavigationActivePageState();
}

class _NavigationActivePageState extends ConsumerState<_NavigationActivePage> {
  late final MapController _mapController;
  LatLng? _currentLocation;
  LatLng? _previousLocation;
  double _heading = 0.0;
  double _currentZoom = 16.0;
  bool _hasFittedBounds = false;

  double _bearingBetween(LatLng from, LatLng to) {
    // Returns bearing in degrees from north
    final double lat1 = from.latitude * math.pi / 180;
    final double lat2 = to.latitude * math.pi / 180;
    final double dLon = (to.longitude - from.longitude) * math.pi / 180;

    final double y = math.sin(dLon) * math.cos(lat2);
    final double x = math.cos(lat1) * math.sin(lat2) -
        math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
    double brng = math.atan2(y, x);
    brng = brng * 180 / math.pi;
    return (brng + 360) % 360;
  }

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _trackLocation();
  }

  void _trackLocation() {
    // Move map in post-frame so FlutterMap widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.destination != null) {
        _mapController.move(
          LatLng(widget.destination!.latitude, widget.destination!.longitude),
          _currentZoom,
        );
      }
    });
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((pos) {
      if (!mounted) return;
      final loc = LatLng(pos.latitude, pos.longitude);

      // Calculate heading from bearing if we have previous location
      if (_previousLocation != null) {
        final bearing = _bearingBetween(_previousLocation!, loc);
        setState(() => _heading = bearing);
      }

      _previousLocation = loc;
      setState(() => _currentLocation = loc);
      _mapController.move(loc, _currentZoom);
      ref.read(routeProvider.notifier).updatePosition(loc);
      ref.read(routeProvider.notifier).updateSpeed(pos.speed * 3.6); // m/s to km/h
    });
  }

  void _fitRouteBounds(nav.Route route) {
    final points = route.decodePolyline(route.polyline);
    if (points.length < 2) return;

    // Guard: if start and end are same point, skip fitting (would produce Infinity zoom)
    final unique = points.length < 3 || (points.first == points.last && points.length < 5);
    if (unique) return;

    final bounds = LatLngBounds.fromPoints(points);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        _mapController.fitCamera(CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(60),
        ));
      } catch (_) {
        // Ignore fit errors (degenerate bounds, etc.)
      }
    });
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(routeProvider);
    final route = state.route;

    // Fit route bounds once when route first loads
    if (route != null && !_hasFittedBounds) {
      _hasFittedBounds = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fitRouteBounds(route);
      });
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Stack(
          children: [
            // Map
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _currentLocation ?? (widget.destination != null
                    ? LatLng(widget.destination!.latitude, widget.destination!.longitude)
                    : const LatLng(-6.2088, 106.8456)),
                initialZoom: _currentZoom,
                interactionOptions: const InteractionOptions(flags: InteractiveFlag.all),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.nmaxnav.nmaxnav_flutter',
                ),
                if (route != null)
                  PolylineLayer(polylines: [
                    Polyline(
                      points: route.decodePolyline(route.polyline),
                      color: AppColors.primaryContainer,
                      strokeWidth: 5,
                    ),
                  ]),
                MarkerLayer(markers: [
                  // Start marker
                  if (route != null)
                    Marker(
                      width: 40, height: 40,
                      point: route.startPoint,
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFF22C55E),
                        ),
                        child: const Icon(Icons.my_location, color: Colors.white, size: 22),
                      ),
                    ),
                  // End marker
                  if (route != null && widget.destination != null)
                    Marker(
                      width: 40, height: 40,
                      point: LatLng(widget.destination!.latitude, widget.destination!.longitude),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFFEF4444),
                        ),
                        child: const Icon(Icons.location_on, color: Colors.white, size: 22),
                      ),
                    ),
                  // Current position marker (rotated by heading)
                  Marker(
                    width: 40, height: 40,
                    point: _currentLocation ?? (widget.destination != null
                        ? LatLng(widget.destination!.latitude, widget.destination!.longitude)
                        : const LatLng(-6.2088, 106.8456)),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withOpacity(0.3),
                        border: Border.all(color: AppColors.primary, width: 3),
                      ),
                      child: Transform.rotate(
                        angle: _heading * math.pi / 180.0,
                        child: const Icon(Icons.navigation, color: Colors.white, size: 22),
                      ),
                    ),
                  ),
                ]),
              ],
            ),

            // Instruction card
            if (state.currentInstruction != null)
              Positioned(
                top: AppSpacing.marginEdge,
                left: AppSpacing.marginEdge,
                right: AppSpacing.marginEdge,
                child: NavigationInstructionCard(
                  instruction: state.currentInstruction!,
                  currentSpeed: state.currentSpeed,
                  remainingDistance: state.remainingDistance,
                ),
              ),

            // Destination info top bar (shown when no instruction)
            if (state.currentInstruction == null && widget.destination != null)
              Positioned(
                top: AppSpacing.marginEdge,
                left: AppSpacing.marginEdge,
                right: AppSpacing.marginEdge,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    boxShadow: AppElevation.elevatedShadow(context),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.flag, color: AppColors.primary, size: 20),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'To: ${widget.destination!.name}',
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              widget.destination!.address,
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Stop button
            Positioned(
              bottom: AppSpacing.containerPadding,
              left: AppSpacing.marginEdge,
              right: AppSpacing.marginEdge,
              child: SizedBox(
                width: double.infinity,
                height: AppSpacing.touchTargetMin,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(routeProvider.notifier).stopNavigation();
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                  icon: const Icon(Icons.stop_circle_outlined),
                  label: const Text('End Navigation'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: AppColors.onError,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                    textStyle: AppTypography.buttonLarge,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----- Skeleton helpers -----

Widget _buildRouteLoadingSkeleton({int tileCount = 4}) {
  return Column(
    children: List.generate(tileCount, (_) => Expanded(
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainerHigh.withOpacity(0.5),
            ),
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
            ),
          ),
        ),
      ),
    )),
  );
}

Widget _buildSkeletonStat(double width) {
  return Container(
    height: 14,
    width: width,
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}
