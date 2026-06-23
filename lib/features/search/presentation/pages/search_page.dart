import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:nmaxnav_flutter/features/search/presentation/providers/search_provider.dart';
import 'package:nmaxnav_flutter/features/navigation/domain/entities/route.dart';
import 'package:nmaxnav_flutter/shared/widgets/navigation/search_result_card.dart';

/// Full-screen search page for destination lookup
class SearchPage extends ConsumerStatefulWidget {
  final void Function(SearchResult result)? onDestinationSelected;

  const SearchPage({super.key, this.onDestinationSelected});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () => _focusNode.requestFocus());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Search header bar
            _buildSearchHeader(state, notifier),

            // Content area
            Expanded(child: _buildContent(state, notifier)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchHeader(SearchState state, SearchNotifier notifier) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginEdge,
        AppSpacing.md,
        AppSpacing.marginEdge,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
        ),
      ),
      child: Row(
        children: [
          // Back button
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, size: 22),
              color: AppColors.onSurface,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          const SizedBox(width: AppSpacing.md),

          // Search text field
          Expanded(
            child: Focus(
              focusNode: _focusNode,
              child: Container(
                height: AppSpacing.touchTargetMin,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(
                    color: _focusNode.hasFocus
                        ? AppColors.primary
                        : AppColors.outlineVariant,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: notifier.onQueryChanged,
                  decoration: InputDecoration(
                    hintText: 'Search destination...',
                    hintStyle: AppTypography.bodyLarge.copyWith(
                      color: AppColors.onSurfaceVariant.withOpacity(0.6),
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.lg,
                    ),
                    suffixIcon: state.query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 20),
                            color: AppColors.onSurfaceVariant,
                            onPressed: () {
                              _searchController.clear();
                              notifier.clearSearch();
                            },
                          )
                        : null,
                  ),
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(SearchState state, SearchNotifier notifier) {
    // Loading state
    if (state.isSearching) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    // Error state
    if (state.errorMessage != null && state.results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.containerPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search_off, size: 48, color: AppColors.onSurfaceVariant.withOpacity(0.5)),
              const SizedBox(height: AppSpacing.lg),
              Text(
                state.errorMessage!,
                style: AppTypography.bodyLarge.copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // Results list
    if (state.results.isNotEmpty) {
      return ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.marginEdge,
          vertical: AppSpacing.sm,
        ),
        itemCount: state.results.length + 1, // +1 for result count header
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Text(
                '${state.resultCount} results found',
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            );
          }
          final result = state.results[index - 1];
          return SearchResultCard(
            result: result,
            onTap: () {
              notifier.selectResult(result);
              widget.onDestinationSelected?.call(result);
              Navigator.of(context).pop(result);
            },
          );
        },
      );
    }

    // Recent searches (when no active search)
    if (state.recentSearches.isNotEmpty && state.query.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.marginEdge,
              AppSpacing.lg,
              AppSpacing.marginEdge,
              AppSpacing.sm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent', style: AppTypography.titleMedium.copyWith(color: AppColors.onSurface)),
                TextButton(
                  onPressed: () async {
                    await notifier.clearHistory();
                  },
                  child: Text('Clear', style: AppTypography.labelMedium.copyWith(color: AppColors.primary)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginEdge),
              itemCount: state.recentSearches.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
              itemBuilder: (context, index) {
                final result = state.recentSearches[index];
                return SearchResultCard(
                  result: result,
                  onTap: () {
                    notifier.selectResult(result);
                    widget.onDestinationSelected?.call(result);
                    Navigator.of(context).pop(result);
                  },
                );
              },
            ),
          ),
        ],
      );
    }

    // Empty initial state
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search, size: 64, color: AppColors.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Where do you want to go?',
            style: AppTypography.bodyLarge.copyWith(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
