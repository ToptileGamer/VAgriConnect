/// App-wide semantic colours that sit outside (or override) the seeded
/// Material colour scheme. Green is the only brand hue used; no gradients.
library;

import 'dart:ui';

class AppColors {
  AppColors._();

  /// Seed green for Material's ColorScheme (light and dark).
  static const seed = 0xFF17663A;

  /// Deep green used for solid hero surfaces, app bars on key screens.
  static const brandDark = Color(0xFF0F3D26);

  /// Warm soil brown, used sparingly for "provider / labour" accents.
  static const soil = Color(0xFF8A5A2B);

  /// Amber used for pending / warning states.
  static const warning = Color(0xFFA16207);
  static const warningContainer = Color(0xFFFCF3D9);
  static const warningDark = Color(0xFFFFDF6E);

  /// Success / verified.
  static const success = Color(0xFF17663A);
  static const successContainer = Color(0xFFE2F3E7);

  /// Destructive.
  static const destructive = Color(0xFFB42318);
  static const destructiveContainer = Color(0xFFFEECE9);

  /// Neutral status.
  static const neutral = Color(0xFF5B6359);
  static const neutralContainer = Color(0xFFEEEFEA);

  /// Rating stars (kept amber-yellow, not brand green).
  static const star = Color(0xFFC98A03);

  /// Category placeholder backgrounds, one per listing category. These
  /// replace photos so no AI-generated or stock imagery is needed.
  static const machineryBg = Color(0xFFE3EFE7);
  static const labourBg = Color(0xFFF3EBE2);
  static const trolleyBg = Color(0xFFE8EDF5);
  static const sprayerBg = Color(0xFFE6F1EF);
  static const harvesterBg = Color(0xFFF3EFE2);
}
