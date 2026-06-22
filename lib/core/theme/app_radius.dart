import 'package:flutter/material.dart';

class AppRadius {
  // Radius scale
  static const double sm = 4.0;     // 0.25rem
  static const double DEFAULT = 8.0; // 0.5rem
  static const double md = 12.0;    // 0.75rem
  static const double lg = 16.0;    // 1rem
  static const double xl = 24.0;    // 1.5rem
  static const double xxl = 32.0;   // 2rem
  static const double full = 9999.0;

  // Component-specific radius
  static const Radius buttonRadius = Radius.circular(lg);
  static const Radius cardRadius = Radius.circular(lg);
  static const Radius dialogRadius = Radius.circular(xl);
  static const Radius sheetRadius = Radius.circular(xl);
  static const Radius inputRadius = Radius.circular(lg);
  static const Radius chipRadius = Radius.circular(md);
  static const Radius fabRadius = Radius.circular(xl);

  // BorderRadius objects
  static const BorderRadius buttonBorder = BorderRadius.all(buttonRadius);
  static const BorderRadius cardBorder = BorderRadius.all(cardRadius);
  static const BorderRadius dialogBorder = BorderRadius.all(dialogRadius);
  static const BorderRadius sheetBorder = BorderRadius.only(
    topLeft: sheetRadius,
    topRight: sheetRadius,
  );
  static const BorderRadius inputBorder = BorderRadius.all(inputRadius);
  static const BorderRadius chipBorder = BorderRadius.all(chipRadius);
  static const BorderRadius fabBorder = BorderRadius.all(fabRadius);

  // Navigation-specific radius
  static const double navigationCardRadius = xl;
  static const double navigationInstructionRadius = lg;
  static const double mapButtonRadius = lg;

  // Shape builders
  static RoundedRectangleBorder roundedRectangleBorder({double radius = lg}) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
  }

  static StadiumBorder stadiumBorder() {
    return const StadiumBorder();
  }

  static CircleBorder circleBorder() {
    return const CircleBorder();
  }
}
