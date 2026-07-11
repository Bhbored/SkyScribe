import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class ThemeSelector {
  static final ThemeData lightTheme = _buildTheme(Brightness.light);
  static final ThemeData darkTheme = _buildTheme(Brightness.dark);

  static ThemeData light() => lightTheme;

  static ThemeData dark() => darkTheme;

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final colorScheme = isDark
        ? const ColorScheme.dark(
            primary: AppColors.primaryContainer,
            onPrimary: AppColors.onPrimary,
            primaryContainer: AppColors.primary,
            onPrimaryContainer: AppColors.onPrimaryContainer,
            secondary: AppColors.secondaryContainer,
            onSecondary: AppColors.onSecondaryContainer,
            secondaryContainer: AppColors.secondary,
            onSecondaryContainer: AppColors.onSecondary,
            tertiary: AppColors.tertiaryFixedDim,
            onTertiary: AppColors.onTertiaryFixed,
            surface: AppColors.inverseSurface,
            onSurface: AppColors.inverseOnSurface,
            surfaceContainerHighest: AppColors.inverseSurface,
            onSurfaceVariant: AppColors.inverseOnSurface,
            error: AppColors.error,
            onError: AppColors.onError,
            outline: AppColors.outline,
            outlineVariant: AppColors.outlineVariant,
          )
        : const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: AppColors.onPrimary,
            primaryContainer: AppColors.primaryContainer,
            onPrimaryContainer: AppColors.onPrimaryContainer,
            secondary: AppColors.secondary,
            onSecondary: AppColors.onSecondary,
            secondaryContainer: AppColors.secondaryContainer,
            onSecondaryContainer: AppColors.onSecondaryContainer,
            tertiary: AppColors.tertiary,
            onTertiary: AppColors.onTertiary,
            surface: AppColors.surfaceContainerLowest,
            onSurface: AppColors.onSurface,
            surfaceContainerHighest: AppColors.surfaceContainerHighest,
            onSurfaceVariant: AppColors.onSurfaceVariant,
            error: AppColors.error,
            onError: AppColors.onError,
            outline: AppColors.outline,
            outlineVariant: AppColors.outlineVariant,
          );

    final textTheme = GoogleFonts.interTextTheme().apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: isDark
          ? AppColors.inverseSurface
          : AppColors.background,
      primaryColor: colorScheme.primary,
      colorScheme: colorScheme,
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
