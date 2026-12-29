import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Centralized typography styles using Inter via Google Fonts with instant
/// system sans-serif fallbacks so text renders without blocking.
abstract final class AppTextStyles {
  static const List<String> _sansFallback = [
    'Inter',
    'system-ui',
    '-apple-system',
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];

  static TextStyle get heroName => GoogleFonts.inter(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.12,
        letterSpacing: -0.8,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get heroSubtitle => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.accent,
        height: 1.35,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get sectionTitle => GoogleFonts.inter(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.2,
        letterSpacing: -0.5,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get eyebrow => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.textMuted,
        letterSpacing: 1.8,
        height: 1.4,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get cardTitle => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.35,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get body => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.6,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get bodySmall => GoogleFonts.inter(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.55,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get button => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ).copyWith(fontFamilyFallback: _sansFallback);

  static TextStyle get chip => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        height: 1.2,
      ).copyWith(fontFamilyFallback: _sansFallback);
}
