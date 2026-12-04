import 'package:flutter/material.dart';

/// Strict color palette for Pradeep Trivedi's portfolio.
/// Foundation: deep navy/black & white with Electric Blue (#2563EB) & Cyan Blue (#38BDF8) accents.
/// Red and purple are intentionally excluded across the entire app.
abstract final class AppColors {
  static const Color background = Color(0xFF040711);
  static const Color backgroundDeep = Color(0xFF02040A);
  static const Color cardBackground = Color(0xFF0B1120);
  static const Color surfaceElevated = Color(0xFF111A2E);
  static const Color glassSurface = Color(0xB80B1222);
  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xFFA1A1AA);
  static const Color mutedText = Color(0xFF71717A);
  static const Color primaryAccent = Color(0xFF2563EB);
  static const Color primaryAccentHover = Color(0xFF3B82F6);
  static const Color cyanAccent = Color(0xFF38BDF8);
  static const Color primaryAccentSoft = Color(0x1F2563EB);
  static const Color border = Color(0xFF1E293B);
  static const Color borderHover = Color(0xFF3B82F6);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
}
