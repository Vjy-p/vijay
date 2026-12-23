import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Shared typography helpers built on Space Grotesk, Space Mono, and Manrope.
abstract final class AppTextStyles {
  static TextStyle display({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w700,
    double height = 1.03,
    double letterSpacing = -2.7,
    Color color = AppColors.textPrimary,
  }) => GoogleFonts.spaceGrotesk(
    fontSize: fontSize,
    fontWeight: fontWeight,
    height: height,
    letterSpacing: letterSpacing,
    color: color,
  );

  static TextStyle mono({
    double fontSize = 12,
    Color color = AppColors.muted,
    double? letterSpacing,
  }) => GoogleFonts.spaceMono(
    fontSize: fontSize,
    color: color,
    letterSpacing: letterSpacing,
  );

  static const TextStyle bodyMuted = TextStyle(
    color: AppColors.muted,
    fontSize: 14,
    height: 1.7,
  );

  static const TextStyle eyebrow = TextStyle(
    color: AppColors.accent,
    fontSize: 12,
    letterSpacing: 1.8,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.1,
  );
}
