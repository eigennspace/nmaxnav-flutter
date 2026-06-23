import 'package:flutter/material.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';

/// Reusable card for displaying a search result
class SearchResultCard extends StatelessWidget {
  final SearchResult result;
  final VoidCallback onTap;

  const SearchResultCard({
    super.key,
    required this.result,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: AppColors.outlineVariant.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Location icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _iconColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  _iconData,
                  color: _iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // Name and address
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.name,
                      style: AppTypography.bodyLarge.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      result.address,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Arrow
              Icon(
                Icons.chevron_right,
                color: AppColors.onSurfaceVariant,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData get _iconData {
    switch (result.type) {
      case LocationType.poi:
        return Icons.place;
      case LocationType.city:
        return Icons.location_city;
      case LocationType.address:
        return Icons.home;
      case LocationType.street:
        return Icons.signpost;
      default:
        return Icons.location_on;
    }
  }

  Color get _iconColor {
    return result.isPOI ? AppColors.tertiary : AppColors.primary;
  }
}
