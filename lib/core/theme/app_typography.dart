import 'package:flutter/material.dart';

class AppTypography {
  // Font families
  static const String hankenGrotesk = 'Hanken Grotesk';
  static const String jetbrainsMono = 'JetBrains Mono';

  // Display styles
  static const TextStyle displayLarge = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 48,
    fontWeight: FontWeight.w800,
    height: 56 / 48,
    letterSpacing: -0.02,
  );

  // Headline styles
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 40 / 32,
  );

  static const TextStyle headlineLargeMobile = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 36 / 28,
  );

  // Title styles
  static const TextStyle titleLarge = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 28 / 22,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
  );

  // Body styles
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 26 / 18,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );

  // Label styles
  static const TextStyle labelLarge = TextStyle(
    fontFamily: jetbrainsMono,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 20 / 16,
    letterSpacing: 0.05,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: jetbrainsMono,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.08,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: jetbrainsMono,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 14 / 10,
    letterSpacing: 0.1,
  );

  // Button text
  static const TextStyle buttonLarge = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: 0.0,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
    letterSpacing: 0.0,
  );

  // Navigation instruction styles (optimized for readability while riding)
  static const TextStyle navigationInstruction = TextStyle(
    fontFamily: hankenGrotesk,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    letterSpacing: -0.01,
  );

  static const TextStyle navigationDistance = TextStyle(
    fontFamily: jetbrainsMono,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    letterSpacing: 0.05,
  );
}
