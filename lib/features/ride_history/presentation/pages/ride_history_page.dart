import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_theme.dart';

/// Ride history page - displays past navigation sessions
/// Matches the design from ride-history.png
class RideHistoryPage extends ConsumerStatefulWidget {
  const RideHistoryPage({super.key});

  @override
  ConsumerState<RideHistoryPage> createState() => _RideHistoryPageState();
}

class _RideHistoryPageState extends ConsumerState<RideHistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: _buildRideList(),
    );
  }

  /// Build app bar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: true,
      title: Text(
        'Ride History',
        style: AppTypography.titleLarge.copyWith(
          color: AppColors.onSurface,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        // Filter button
        IconButton(
          icon: const Icon(Icons.filter_list_outlined),
          color: AppColors.onSurfaceVariant,
          onPressed: () {
            // Show filter dialog
          },
        ),

        // Sort button
        IconButton(
          icon: const Icon(Icons.sort_outlined),
          color: AppColors.onSurfaceVariant,
          onPressed: () {
            // Show sort options
          },
        ),
      ],
    );
  }

  /// Build ride list
  Widget _buildRideList() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      itemCount: 5, // Sample data
      itemBuilder: (context, index) {
        return _buildRideCard(index);
      },
    );
  }

  /// Build individual ride card
  Widget _buildRideCard(int index) {
    // Sample ride data
    final rides = [
      {
        'destination': 'Downtown Office',
        'date': 'Today, 9:30 AM',
        'distance': '12.5 km',
        'duration': '25 min',
        'avgSpeed': '48 km/h',
      },
      {
        'destination': 'City Mall',
        'date': 'Yesterday, 6:15 PM',
        'distance': '8.3 km',
        'duration': '18 min',
        'avgSpeed': '42 km/h',
      },
      {
        'destination': 'Beach Road',
        'date': 'Jun 15, 3:00 PM',
        'distance': '25.7 km',
        'duration': '35 min',
        'avgSpeed': '52 km/h',
      },
      {
        'destination': 'Airport',
        'date': 'Jun 14, 7:00 AM',
        'distance': '45.2 km',
        'duration': '55 min',
        'avgSpeed': '55 km/h',
      },
      {
        'destination': 'Mountain View Point',
        'date': 'Jun 12, 10:30 AM',
        'distance': '67.8 km',
        'duration': '1h 25min',
        'avgSpeed': '48 km/h',
      },
    ];

    if (index >= rides.length) return const SizedBox.shrink();

    final ride = rides[index];

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.glassSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: AppElevation.innerGlowBorder(),
        boxShadow: AppElevation.glassmorphicShadow(context),
      ),
      child: InkWell(
        onTap: () {
          // Show ride details
        },
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.containerPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  // Destination icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                    child: Icon(
                      Icons.location_on_outlined,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),

                  const SizedBox(width: AppSpacing.lg),

                  // Destination and date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ride['destination'] as String,
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          ride['date'] as String,
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Arrow icon
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.onSurfaceVariant,
                    size: 24,
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.lg),

              // Stats row
              Row(
                children: [
                  // Distance
                  _buildStatItem(
                    icon: Icons.straighten,
                    label: 'Distance',
                    value: ride['distance'] as String,
                  ),

                  const SizedBox(width: AppSpacing.xl),

                  // Duration
                  _buildStatItem(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: ride['duration'] as String,
                  ),

                  const SizedBox(width: AppSpacing.xl),

                  // Average speed
                  _buildStatItem(
                    icon: Icons.speed,
                    label: 'Avg Speed',
                    value: ride['avgSpeed'] as String,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build stat item for ride card
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: AppColors.secondary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.onSurface,
              fontFamily: AppTypography.jetbrainsMono,
            ),
          ),
        ],
      ),
    );
  }
}
