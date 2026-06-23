import 'package:flutter/material.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_elevation.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';

/// HUD-style card showing the current navigation instruction
class NavigationInstructionCard extends StatelessWidget {
  final NavigationInstruction instruction;
  final double currentSpeed;
  final double remainingDistance;
  final Duration? eta;

  const NavigationInstructionCard({
    super.key,
    required this.instruction,
    this.currentSpeed = 0,
    this.remainingDistance = 0,
    this.eta,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.marginEdge),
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
          // Instruction row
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
                child: Icon(_turnIcon, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: AppSpacing.lg),

              // Instruction text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      instruction.action.toUpperCase(),
                      style: AppTypography.navigationInstruction.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    if (instruction.streetName.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          'onto ${instruction.streetName}',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // Telemetry row
          Row(
            children: [
              // Distance to turn
              _buildTelemetryItem(
                icon: Icons.straighten,
                label: instruction.formattedDistance(),
                color: AppColors.secondary,
              ),
              const SizedBox(width: AppSpacing.xl),

              // ETA
              if (eta != null)
                _buildTelemetryItem(
                  icon: Icons.access_time,
                  label: _formatDuration(eta!),
                  color: AppColors.secondary,
                ),
              if (eta != null) const SizedBox(width: AppSpacing.xl),

              // Speed
              _buildTelemetryItem(
                icon: Icons.speed,
                label: '${currentSpeed.toStringAsFixed(0)} km/h',
                color: AppColors.tertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTelemetryItem({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.labelMedium.copyWith(color: color)),
      ],
    );
  }

  IconData get _turnIcon {
    switch (instruction.type) {
      case InstructionType.turnLeft:
      case InstructionType.sharpLeft:
      case InstructionType.slightLeft:
        return Icons.turn_left;
      case InstructionType.turnRight:
      case InstructionType.sharpRight:
      case InstructionType.slightRight:
        return Icons.turn_right;
      case InstructionType.straight:
        return Icons.north;
      case InstructionType.uTurn:
        return Icons.u_turn_left;
      case InstructionType.roundabout:
        return Icons.roundabout_left;
      case InstructionType.arrive:
        return Icons.location_on;
      default:
        return Icons.navigation;
    }
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    if (m > 0) return '${m}m';
    return '${d.inSeconds}s';
  }
}
