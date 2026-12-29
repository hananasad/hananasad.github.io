import 'package:flutter/material.dart';

/// Centralized color palette derived from Reference design.pdf.
abstract final class AppColors {
  // Backgrounds & Surfaces
  static const Color background = Color(0xFF0B0F17);
  static const Color surface = Color(0xFF101622);
  static const Color surfaceElevated = Color(0xFF161E2E);

  // Borders
  static const Color border = Color(0xFF1E293B);
  static const Color borderHover = Color(0x6634D399);

  // Accents
  static const Color accent = Color(0xFF34D399);
  static const Color accentDark = Color(0xFF0D2E26);
  static const Color accentTextOnButton = Color(0xFF061A14);

  // Typography
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  // Feedback
  static const Color error = Color(0xFFF87171);
}
