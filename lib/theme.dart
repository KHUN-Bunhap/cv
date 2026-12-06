import 'package:material_ui/material_ui.dart';

/// Central palette so every section of the CV stays visually consistent.
abstract final class CvColors {
  static const Color ink = Color(0xFF0F172A);
  static const Color body = Color(0xFF334155);
  static const Color muted = Color(0xFF64748B);
  static const Color accent = Color(0xFF0F766E);
  static const Color accentSoft = Color(0xFFF0FDFA);
  static const Color line = Color(0xFFE2E8F0);
  static const Color page = Color(0xFFEEF2F6);
  static const Color sidebar = Color(0xFFF8FAFC);
}

/// Type scale for the CV. Sizes are tuned for both screen and printing.
abstract final class CvText {
  static const TextStyle name = TextStyle(
    fontSize: 30,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
    color: CvColors.ink,
  );

  static const TextStyle role = TextStyle(
    fontSize: 13,
    height: 1.45,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    color: CvColors.accent,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.5,
    color: CvColors.accent,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 13.5,
    height: 1.6,
    color: CvColors.body,
  );

  static const TextStyle entryTitle = TextStyle(
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w700,
    color: CvColors.ink,
  );

  static const TextStyle entryOrg = TextStyle(
    fontSize: 13,
    height: 1.45,
    fontWeight: FontWeight.w500,
    color: CvColors.body,
  );

  static const TextStyle meta = TextStyle(
    fontSize: 11.5,
    height: 1.3,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: CvColors.muted,
  );

  static const TextStyle chip = TextStyle(
    fontSize: 12,
    height: 1.2,
    fontWeight: FontWeight.w500,
    color: CvColors.body,
  );

  static const TextStyle groupLabel = TextStyle(
    fontSize: 12.5,
    height: 1.3,
    fontWeight: FontWeight.w700,
    color: CvColors.ink,
  );

  static const TextStyle sidebarHeading = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.5,
    color: CvColors.muted,
  );

  static const TextStyle contact = TextStyle(
    fontSize: 13,
    height: 1.4,
    color: CvColors.body,
  );
}
