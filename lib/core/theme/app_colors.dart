import 'package:flutter/material.dart';

class AppColors {
  // Primary (Deep Navy)
  static const Color primary = Color(0xFF000A1E);
  static const Color onPrimary = Colors.white;
  static const Color primaryContainer = Color(0xFF002147);
  static const Color onPrimaryContainer = Color(0xFF708AB5);

  // Secondary (Gold/Accent)
  static const Color secondary = Color(0xFF755B00);
  static const Color onSecondary = Colors.white;
  static const Color secondaryContainer = Color(0xFFFFD660);
  static const Color onSecondaryContainer = Color(0xFF755C00);

  // Fixed & Variant Tokens
  static const Color primaryFixed = Color(0xFFD6E3FF);
  static const Color onPrimaryFixed = Color(0xFF001B3D);
  static const Color primaryFixedDim = Color(0xFFAEC7F6);
  static const Color onPrimaryFixedVariant = Color(0xFF2D476F);

  static const Color secondaryFixed = Color(0xFFFFE08E);
  static const Color onSecondaryFixed = Color(0xFF241A00);
  static const Color secondaryFixedDim = Color(0xFFEAC24E);
  static const Color onSecondaryFixedVariant = Color(0xFF584400);

  // Tertiary
  static const Color tertiary = Color(0xFF000A1D);
  static const Color onTertiary = Colors.white;
  static const Color tertiaryContainer = Color(0xFF052142);
  static const Color onTertiaryContainer = Color(0xFF7389B0);
  static const Color tertiaryFixed = Color(0xFFD5E3FF);
  static const Color onTertiaryFixed = Color(0xFF001B3C);
  static const Color tertiaryFixedDim = Color(0xFFB0C7F1);
  static const Color onTertiaryFixedVariant = Color(0xFF30476A);

  // Surface & Background
  static const Color background = Color(0xFFF8F9FA);
  static const Color onBackground = Color(0xFF191C1D);
  static const Color surface = Color(0xFFF8F9FA);
  static const Color onSurface = Color(0xFF191C1D);
  static const Color onSurfaceVariant = Color(0xFF44474E);
  static const Color surfaceVariant = Color(0xFFE1E3E4);
  static const Color surfaceBright = Color(0xFFF8F9FA);
  static const Color surfaceDim = Color(0xFFD9DADB);
  
  // Surface Containers
  static const Color surfaceContainerLowest = Colors.white;
  static const Color surfaceContainerLow = Color(0xFFF3F4F5);
  static const Color surfaceContainer = Color(0xFFEDEEEF);
  static const Color surfaceContainerHigh = Color(0xFFE7E8E9);
  static const Color surfaceContainerHighest = Color(0xFFE1E3E4);

  // Outline & Neutral
  static const Color outline = Color(0xFF74777F);
  static const Color outlineVariant = Color(0xFFC4C6CF);

  // Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Colors.white;
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Legacy/Helper mappings
  static const Color accent = secondary;
  static const Color textPrimary = primary;
  static const Color textSecondary = onSurfaceVariant;
  static const Color textLight = outline;
}
