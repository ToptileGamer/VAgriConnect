import 'package:flutter/material.dart';

import 'app_colors.dart';

/// App theme. Solid fills, 8 to 14 px corner radii, no stadium (pill)
/// shapes, no gradients. Touch targets stay at least 48 px.
class AppTheme {
  AppTheme._();

  static const pageRadius = 12.0;
  static const controlRadius = 10.0;
  static const chipRadius = 8.0;
  static const dialogRadius = 14.0;

  static ThemeData light() => _theme(Brightness.light);

  static ThemeData dark() => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(AppColors.seed),
      brightness: brightness,
    );

    final textTheme = _textTheme(brightness).apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'Inter',
      scaffoldBackgroundColor:
          brightness == Brightness.light
              ? const Color(0xFFF7F8F5)
              : scheme.surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        backgroundColor:
            brightness == Brightness.light
                ? const Color(0xFFF7F8F5)
                : scheme.surface,
        foregroundColor: scheme.onSurface,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color:
            brightness == Brightness.light ? Colors.white : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(pageRadius),
          side: BorderSide(
            color:
                brightness == Brightness.light
                    ? const Color(0xFFE3E6DF)
                    : scheme.outline.withValues(alpha: 0.3),
          ),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: 0.55),
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          side: BorderSide(color: scheme.outline),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor:
            brightness == Brightness.light ? Colors.white : scheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(controlRadius),
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(controlRadius),
          borderSide: BorderSide(color: scheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(controlRadius),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
        labelStyle: textTheme.bodyMedium,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(chipRadius),
        ),
        side: BorderSide(color: scheme.outlineVariant),
        selectedColor: scheme.primaryContainer,
        showCheckmark: false,
        labelStyle: textTheme.labelMedium,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 68,
        backgroundColor:
            brightness == Brightness.light ? Colors.white : scheme.surface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(
          textTheme.labelMedium?.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          side: BorderSide(color: scheme.outline),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: scheme.primary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        labelStyle: textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        dividerColor: scheme.outlineVariant.withValues(alpha: 0.55),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(dialogRadius),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        showDragHandle: true,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(controlRadius),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.primaryContainer,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.windows: OpenUpwardsPageTransitionsBuilder(),
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        },
      ),
    );
  }

  /// Inter static weights from bundled assets, with Noto Sans Kannada as
  /// the first fallback so Kannada text and the rupee glyph always render.
  static TextTheme _textTheme(Brightness brightness) {
    const fallback = <String>['NotoSansKannada'];
    TextStyle style(
      double size, {
      FontWeight weight = FontWeight.w400,
      double height = 1.35,
      double spacing = 0,
    }) => TextStyle(
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      fontFamily: 'Inter',
      fontFamilyFallback: fallback,
      textBaseline: TextBaseline.alphabetic,
    );

    return TextTheme(
      displaySmall: style(32, weight: FontWeight.w700, height: 1.2),
      headlineLarge: style(28, weight: FontWeight.w700, height: 1.25),
      headlineMedium: style(24, weight: FontWeight.w700, height: 1.25),
      headlineSmall: style(21, weight: FontWeight.w700, height: 1.3),
      titleLarge: style(18, weight: FontWeight.w600, height: 1.3),
      titleMedium: style(16, weight: FontWeight.w600, height: 1.35),
      titleSmall: style(14, weight: FontWeight.w600, height: 1.35),
      bodyLarge: style(16),
      bodyMedium: style(14),
      bodySmall: style(12.5),
      labelLarge: style(14, weight: FontWeight.w600),
      labelMedium: style(12.5, weight: FontWeight.w600),
      labelSmall: style(11, weight: FontWeight.w600, spacing: 0.2),
    );
  }
}
