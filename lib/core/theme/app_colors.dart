import 'package:flutter/material.dart';

class AppColors {
  // Surface colors
  static const surface = Color(0xFF0f141b);
  static const surfaceDim = Color(0xFF0f141b);
  static const surfaceBright = Color(0xFF343941);
  static const surfaceContainerLowest = Color(0xFF090f15);
  static const surfaceContainerLow = Color(0xFF171c23);
  static const surfaceContainer = Color(0xFF1b2027);
  static const surfaceContainerHigh = Color(0xFF252a32);
  static const surfaceContainerHighest = Color(0xFF30353d);

  // On-surface colors
  static const onSurface = Color(0xFFdee2ec);
  static const onSurfaceVariant = Color(0xFFc3c6d7);

  // Inverse colors
  static const inverseSurface = Color(0xFFdee2ec);
  static const inverseOnSurface = Color(0xFF2c3138);

  // Outline colors
  static const outline = Color(0xFF8d90a0);
  static const outlineVariant = Color(0xFF434655);

  // Surface tint
  static const surfaceTint = Color(0xFFb4c5ff);

  // Primary colors
  static const primary = Color(0xFFb4c5ff);
  static const onPrimary = Color(0xFF002a78);
  static const primaryContainer = Color(0xFF2563eb);
  static const onPrimaryContainer = Color(0xFFeeefff);
  static const inversePrimary = Color(0xFF0053db);

  // Primary fixed colors
  static const primaryFixed = Color(0xFFdbe1ff);
  static const primaryFixedDim = Color(0xFFb4c5ff);
  static const onPrimaryFixed = Color(0xFF00174b);
  static const onPrimaryFixedVariant = Color(0xFF003ea8);

  // Secondary colors
  static const secondary = Color(0xFF4cd7f6);
  static const onSecondary = Color(0xFF003640);
  static const secondaryContainer = Color(0xFF03b5d3);
  static const onSecondaryContainer = Color(0xFF00424e);

  // Secondary fixed colors
  static const secondaryFixed = Color(0xFFacedff);
  static const secondaryFixedDim = Color(0xFF4cd7f6);
  static const onSecondaryFixed = Color(0xFF001f26);
  static const onSecondaryFixedVariant = Color(0xFF004e5c);

  // Tertiary colors
  static const tertiary = Color(0xFF4ae176);
  static const onTertiary = Color(0xFF003915);
  static const tertiaryContainer = Color(0xFF007e37);
  static const onTertiaryContainer = Color(0xFFc1ffc5);

  // Tertiary fixed colors
  static const tertiaryFixed = Color(0xFF6bff8f);
  static const tertiaryFixedDim = Color(0xFF4ae176);
  static const onTertiaryFixed = Color(0xFF002109);
  static const onTertiaryFixedVariant = Color(0xFF005321);

  // Error colors
  static const error = Color(0xFFffb4ab);
  static const onError = Color(0xFF690005);
  static const errorContainer = Color(0xFF93000a);
  static const onErrorContainer = Color(0xFFffdad6);

  // Background colors
  static const background = Color(0xFF0f141b);
  static const onBackground = Color(0xFFdee2ec);
  static const surfaceVariant = Color(0xFF30353d);

  // Glassmorphism helpers
  static Color withGlass(Color color, {double opacity = 0.8}) {
    return color.withOpacity(opacity);
  }

  // Glassmorphic surface
  static Color get glassSurface => withGlass(surfaceContainer, opacity: 0.9);

  // Glassmorphic surface with highlight
  static Color get glassSurfaceHighlight => withGlass(surfaceContainerHigh, opacity: 0.85);
}
