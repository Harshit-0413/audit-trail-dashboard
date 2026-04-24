import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF010409);
  static const Color surface = Color(0xFF0D1117);
  static const Color border = Color(0xFF21262D);
  static const Color textPrimary = Color(0xFFE6EDF3);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textMuted = Color(0xFF6E7681);

  static const Color success = Color(0xFF22C55E);
  static const Color failure = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF60A5FA);

  static const Color successBg = Color(0xFF0F2D1A);
  static const Color failureBg = Color(0xFF2D0F0F);
  static const Color warningBg = Color(0xFF2D1F00);
  static const Color infoBg = Color(0xFF0F1A2D);

  static const Map<String, Color> serviceColors = {
    'payment-service': Color(0xFFA78BFA),
    'auth-service': Color(0xFF34D399),
    'order-service': Color(0xFFFB923C),
    'inventory-service': Color(0xFF38BDF8),
    'notification-service': Color(0xFFF472B6),
  };

  static Color getServiceColor(String serviceName) {
    return serviceColors[serviceName] ?? textSecondary;
  }

  static Color getOutcomeColor(String outcome) {
    switch (outcome) {
      case 'SUCCESS':
        return success;
      case 'FAILURE':
        return failure;
      case 'WARNING':
        return warning;
      default:
        return info;
    }
  }

  static Color getOutcomeBg(String outcome) {
    switch (outcome) {
      case 'SUCCESS':
        return successBg;
      case 'FAILURE':
        return failureBg;
      case 'WARNING':
        return warningBg;
      default:
        return infoBg;
    }
  }

  static TextStyle get displayFont => GoogleFonts.jetBrainsMono(
    color: textPrimary,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get bodyFont => GoogleFonts.inter(color: textPrimary);

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(surface: surface, primary: info),
    textTheme: GoogleFonts.interTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: textPrimary, displayColor: textPrimary),
    dividerColor: border,
    cardColor: surface,
  );
}
