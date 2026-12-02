import 'package:flutter/material.dart';

/// Strict color palette for Pradeep Trivedi's portfolio.
/// Foundation: deep black & white with Electric Blue (#2563EB) accent.
/// Red and purple are intentionally excluded across the entire app.
abstract final class AppColors {
  static const Color background = Color(0xFF050505);
  static const Color cardBackground = Color(0xFF101116);
  static const Color surfaceElevated = Color(0xFF161821);
  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xFFA1A1AA);
  static const Color mutedText = Color(0xFF71717A);
  static const Color primaryAccent = Color(0xFF2563EB);
  static const Color primaryAccentHover = Color(0xFF3B82F6);
  static const Color primaryAccentSoft = Color(0x1F2563EB);
  static const Color border = Color(0xFF252525);
  static const Color borderHover = Color(0xFF3F3F46);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
}
