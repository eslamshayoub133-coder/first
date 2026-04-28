import 'package:flutter/material.dart';

enum AppThemePalette {
  ocean(
    label: 'Ocean',
    seedColor: Color(0xFF1479FF),
    secondaryColor: Color(0xFF4CC9F0),
  ),
  sunset(
    label: 'Sunset',
    seedColor: Color(0xFFFF6B4A),
    secondaryColor: Color(0xFFFFB347),
  ),
  forest(
    label: 'Forest',
    seedColor: Color(0xFF217A5B),
    secondaryColor: Color(0xFFA1C181),
  );

  const AppThemePalette({
    required this.label,
    required this.seedColor,
    required this.secondaryColor,
  });

  final String label;
  final Color seedColor;
  final Color secondaryColor;
}

class AppTheme {
  static ThemeData lightTheme(AppThemePalette palette) =>
      _buildTheme(palette: palette, brightness: Brightness.light);

  static ThemeData darkTheme(AppThemePalette palette) =>
      _buildTheme(palette: palette, brightness: Brightness.dark);

  static ThemeData _buildTheme({
    required AppThemePalette palette,
    required Brightness brightness,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: palette.seedColor,
      brightness: brightness,
    );
    final isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF0F1720)
          : Color.lerp(Colors.white, palette.secondaryColor, 0.10),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: isDark ? 3 : 6,
        color: isDark
            ? Color.lerp(scheme.surface, palette.seedColor, 0.12)
            : Colors.white.withValues(alpha: 0.92),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? scheme.surfaceContainerHighest.withValues(alpha: 0.35)
            : Colors.white.withValues(alpha: 0.85),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.primary, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainerHighest,
        selectedColor: scheme.secondaryContainer,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        labelStyle: TextStyle(color: scheme.onSurface),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
