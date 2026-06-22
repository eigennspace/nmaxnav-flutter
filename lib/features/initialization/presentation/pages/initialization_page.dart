import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_elevation.dart';
import 'package:nmaxnav_flutter/core/theme/app_radius.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_theme.dart';
import 'package:nmaxnav_flutter/core/theme/app_typography.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/initialization/presentation/providers/initialization_provider.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/entities/initialization_state.dart';
import 'package:nmaxnav_flutter/features/home/presentation/pages/home_page.dart';

/// Initialization page - first screen shown when app starts
/// Matches the design from init-screen.png
class InitializationPage extends ConsumerStatefulWidget {
  const InitializationPage({super.key});

  @override
  ConsumerState<InitializationPage> createState() => _InitializationPageState();
}

class _InitializationPageState extends ConsumerState<InitializationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Setup animations
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    // Start animation and initialization
    _animationController.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(initializationProvider.notifier).initialize();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initAsync = ref.watch(initializationProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.surface,
                AppColors.surfaceContainerHighest.withOpacity(0.3),
                AppColors.surface,
              ],
            ),
          ),
          child: Center(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        _buildLogo(size),

                        const SizedBox(height: AppSpacing.xxxl),

                        // App Name
                        _buildAppName(),

                        const SizedBox(height: AppSpacing.lg),

                        // Tagline
                        _buildTagline(),

                        const SizedBox(height: AppSpacing.xxxl * 2),

                        // Initialization Status
                        _buildStatus(initAsync),

                        const SizedBox(height: AppSpacing.xxl),

                        // Action Button
                        _buildActionButton(initAsync),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Build logo section
  Widget _buildLogo(Size screenSize) {
    final logoSize = screenSize.width * 0.3;

    return Container(
      width: logoSize,
      height: logoSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surfaceContainer,
        boxShadow: AppElevation.glassmorphicShadow(context),
      ),
      child: Padding(
        padding: EdgeInsets.all(logoSize * 0.15),
        child: Image.asset(
          'assets/logo.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback if logo image not available
            return Icon(
              Icons.navigation_outlined,
              size: logoSize * 0.6,
              color: AppColors.primary,
            );
          },
        ),
      ),
    );
  }

  /// Build app name section
  Widget _buildAppName() {
    return Text(
      'NMax Navigator',
      style: AppTypography.displayLarge.copyWith(
        color: AppColors.onSurface,
        fontWeight: FontWeight.w800,
        fontSize: 36,
        height: 1.2,
      ),
      textAlign: TextAlign.center,
    );
  }

  /// Build tagline section
  Widget _buildTagline() {
    return Text(
      'Navigate with confidence',
      style: AppTypography.titleMedium.copyWith(
        color: AppColors.onSurfaceVariant,
        fontWeight: FontWeight.w400,
      ),
      textAlign: TextAlign.center,
    );
  }

  /// Build initialization status section
  Widget _buildStatus(InitializationState state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      checkingPermissions: () => _buildProgressCard(
        'Checking Permissions',
        'Verifying required permissions...',
        0.2,
      ),
      requestingPermissions: () => _buildProgressCard(
        'Requesting Permissions',
        'Please grant the required permissions...',
        0.3,
      ),
      initializingServices: (progress, step) => _buildProgressCard(
        step.isNotEmpty ? step : 'Initializing',
        'Setting up navigation services...',
        progress / 100,
      ),
      loadingDatabase: () => _buildProgressCard(
        'Loading Database',
        'Preparing offline navigation data...',
        0.8,
      ),
      connectingServices: () => _buildProgressCard(
        'Connecting Services',
        'Establishing connections...',
        0.9,
      ),
      complete: () => _buildCompleteCard(),
      error: (message, isCritical, errorType) => _buildErrorCard(message, isCritical),
    );
  }

  /// Build progress card
  Widget _buildProgressCard(String title, String subtitle, double progress) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.glassSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: AppElevation.innerGlowBorder(),
        boxShadow: AppElevation.glassmorphicShadow(context),
      ),
      child: Column(
        children: [
          // Progress indicator
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              value: progress,
              color: AppColors.primary,
              backgroundColor: AppColors.surfaceContainerHigh,
              strokeWidth: 3,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Title
          Text(
            title,
            style: AppTypography.labelLarge.copyWith(
              color: AppColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.sm),

          // Subtitle
          Text(
            subtitle,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.md),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: LinearProgressIndicator(
              value: progress,
              color: AppColors.primary,
              backgroundColor: AppColors.surfaceContainerHigh,
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  /// Build complete card
  Widget _buildCompleteCard() {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.tertiary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: AppColors.tertiary.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.tertiary.withOpacity(0.2),
            blurRadius: AppElevation.glowAmount,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Success icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.tertiary.withOpacity(0.2),
            ),
            child: Icon(
              Icons.check,
              color: AppColors.tertiary,
              size: 28,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Success message
          Text(
            'Ready to Navigate',
            style: AppTypography.labelLarge.copyWith(
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  /// Build error card
  Widget _buildErrorCard(String message, bool isCritical) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: AppColors.error.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.error.withOpacity(0.2),
            blurRadius: AppElevation.glowAmount,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Error icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.error.withOpacity(0.2),
            ),
            child: Icon(
              isCritical ? Icons.error_outline : Icons.warning_outlined,
              color: AppColors.error,
              size: 28,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Error message
          Text(
            message,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.error,
            ),
            textAlign: TextAlign.center,
          ),

          if (!isCritical) ...[
            const SizedBox(height: AppSpacing.lg),

            // Retry button
            TextButton.icon(
              onPressed: () {
                ref.read(initializationProvider.notifier).retry();
              },
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(
                'Retry',
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Build action button
  Widget _buildActionButton(InitializationState state) {
    final showButton = state.maybeWhen(
      complete: () => true,
      error: (_, isCritical, __) => !isCritical,
      orElse: () => false,
    );

    if (!showButton) return const SizedBox.shrink();

    return state.maybeWhen(
      complete: () => _buildGetStartedButton(),
      error: (_, isCritical, __) => _buildRetryButton(),
      orElse: () => const SizedBox.shrink(),
    );
  }

  /// Build get started button
  Widget _buildGetStartedButton() {
    return ElevatedButton(
      onPressed: () {
        developer.log('Get Started button pressed - navigating to home');
        // Navigate to home screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const HomePage(),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryContainer,
        foregroundColor: AppColors.onPrimaryContainer,
        minimumSize: const Size(200, AppSpacing.touchTargetMin),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        elevation: 0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Get Started',
            style: AppTypography.buttonLarge.copyWith(
              color: AppColors.onPrimaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            Icons.arrow_forward,
            size: 20,
            color: AppColors.onPrimaryContainer,
          ),
        ],
      ),
    );
  }

  /// Build retry button
  Widget _buildRetryButton() {
    return OutlinedButton(
      onPressed: () {
        ref.read(initializationProvider.notifier).retry();
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        minimumSize: const Size(200, AppSpacing.touchTargetMin),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        side: const BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.refresh,
            size: 20,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Retry',
            style: AppTypography.buttonLarge.copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
