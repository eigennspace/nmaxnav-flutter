import 'package:flutter/material.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';

class AppElevation {
  // Elevation levels (using shadows sparingly, preferring glassmorphism)
  static const double none = 0.0;
  static const double sm = 1.0;
  static const double md = 2.0;
  static const double lg = 4.0;
  static const double xl = 8.0;
  static const double xxl = 16.0;

  // Glassmorphism effects
  static const double backdropBlur = 20.0;
  static const double glowAmount = 8.0;
  static const double strokeWidth = 1.0;

  // Shadow colors (for subtle depth)
  static Color shadowColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.black.withOpacity(0.3)
        : Colors.black.withOpacity(0.1);
  }

  // Glassmorphic shadow
  static List<BoxShadow> glassmorphicShadow(BuildContext context) {
    return [
      BoxShadow(
        color: shadowColor(context),
        blurRadius: glowAmount,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  // Subtle card shadow
  static List<BoxShadow> cardShadow(BuildContext context) {
    return [
      BoxShadow(
        color: shadowColor(context),
        blurRadius: md,
        offset: const Offset(0, 1),
        spreadRadius: 0,
      ),
    ];
  }

  // Elevated shadow (for important elements)
  static List<BoxShadow> elevatedShadow(BuildContext context) {
    return [
      BoxShadow(
        color: shadowColor(context),
        blurRadius: lg,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  // Navigation instruction glow (high visibility)
  static List<BoxShadow> navigationGlow() {
    return [
      BoxShadow(
        color: AppColors.primaryContainer.withOpacity(0.3),
        blurRadius: glowAmount * 1.5,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  // Status indicator glow
  static List<BoxShadow> statusGlow(Color color) {
    return [
      BoxShadow(
        color: color.withOpacity(0.5),
        blurRadius: glowAmount,
        offset: const Offset(0, 0),
        spreadRadius: 0,
      ),
    ];
  }

  // Inner glow for glassmorphic borders
  static Border innerGlowBorder({Color? color}) {
    final glowColor = color ?? AppColors.outlineVariant;
    return Border(
      top: BorderSide(color: glowColor.withOpacity(0.1), width: strokeWidth),
      left: BorderSide(color: glowColor.withOpacity(0.1), width: strokeWidth),
      bottom: BorderSide(color: glowColor.withOpacity(0.2), width: strokeWidth),
      right: BorderSide(color: glowColor.withOpacity(0.2), width: strokeWidth),
    );
  }

  // Outer glow for active elements
  static List<BoxShadow> outerGlow({Color? color, double intensity = 1.0}) {
    final glowColor = color ?? AppColors.primary;
    return [
      BoxShadow(
        color: glowColor.withOpacity(0.3 * intensity),
        blurRadius: glowAmount * intensity,
        offset: const Offset(0, 0),
        spreadRadius: 0,
      ),
    ];
  }
}
