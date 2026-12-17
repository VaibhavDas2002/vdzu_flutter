import 'package:material_ui/material_ui.dart';

/// Brand and semantic colors for VDZU's Material 3 design system.
abstract final class AppColors {
  static const Color brandSeed = Color(0xFF4F46E5); // Indigo
  static const Color wishlistAccent = Color(0xFF0D9488); // Teal
  static const Color cycleAccent = Color(0xFFE11D48); // Rose
  static const Color fertileAccent = Color(0xFF059669); // Emerald
  static const Color ovulationAccent = Color(0xFF7C3AED); // Violet
  static const Color eventsAccent = Color(0xFFD97706); // Amber

  static const List<Color> cycleProfilePalette = [
    Color(0xFFE11D48),
    Color(0xFF7C3AED),
    Color(0xFF0D9488),
    Color(0xFF2563EB),
    Color(0xFFD97706),
    Color(0xFFDB2777),
  ];
}
