import 'package:flutter/material.dart';
import 'app_palette.dart';

class AppTheme {
  static OutlineInputBorder _border([Color color = AppPalette.gray]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: color, width: 0.8),
      );

  static OutlineInputBorder _borderNone() => const OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
    borderSide: BorderSide.none,
  );

  static ThemeData lightTheme({
    required Color primaryColor,
    required String fontFamily,
    double fontSizeScale = 1.0,
  }) {
    final colorScheme = ColorScheme.light(
      primary: primaryColor,
      secondary: AppPalette.yellowGreen,
      tertiary: AppPalette.yaleBlue,
      error: AppPalette.error,
      surface: AppPalette.babyPowder,
      onSurface: AppPalette.gunmetal,
      onPrimary: AppPalette.gunmetal,
      onSecondary: AppPalette.gunmetal,
      onError: AppPalette.white,
    );

    final scaledTextTheme = _scaleTextTheme(_lightTextTheme, fontSizeScale);

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.babyPowder,

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppPalette.gunmetal),
        titleTextStyle: scaledTextTheme.headlineSmall?.copyWith(
          fontSize: 20 * fontSizeScale,
          fontFamily: fontFamily,
        ),
      ),

      textTheme: scaledTextTheme,
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        focusedBorder: _border(primaryColor),
        enabledBorder: _borderNone(),
        errorBorder: _border(AppPalette.error),
        focusedErrorBorder: _border(AppPalette.error),
        border: _borderNone(),
        hintStyle: TextStyle(color: AppPalette.gray, fontFamily: fontFamily),
        labelStyle: TextStyle(
          color: AppPalette.gunmetal,
          fontFamily: fontFamily,
        ),
        errorStyle: const TextStyle(
          color: AppPalette.error,
          fontFamily: "Outfit",
        ),
        filled: true,
        fillColor: AppPalette.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: AppPalette.gunmetal,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16 * fontSizeScale,
            fontFamily: fontFamily,
          ),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: BorderSide(color: primaryColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16 * fontSizeScale,
            fontFamily: fontFamily,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          overlayColor: primaryColor.withValues(alpha: 0.2),
          foregroundColor: primaryColor,
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: fontFamily,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: AppPalette.white,
        elevation: 2,
        shadowColor: AppPalette.gray.withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppPalette.lightGray.withValues(alpha: 0.5)),
        ),
        margin: EdgeInsets.zero,
      ),

      dividerColor: AppPalette.lightGray,
      iconTheme: IconThemeData(color: primaryColor, size: 24 * fontSizeScale),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.lightGray,
        selectedColor: primaryColor,
        labelStyle: TextStyle(
          color: AppPalette.gunmetal,
          fontFamily: fontFamily,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static ThemeData darkTheme({
    required Color primaryColor,
    required String fontFamily,
    double fontSizeScale = 1.0,
  }) {
    final colorScheme = ColorScheme.dark(
      primary: primaryColor,
      secondary: AppPalette.yellow,
      tertiary: AppPalette.paleAzure,
      error: AppPalette.error,
      surface: AppPalette.gunmetal,
      onSurface: AppPalette.babyPowder,
      onPrimary: AppPalette.paleAzure,
      onSecondary: AppPalette.gunmetal,
      onError: AppPalette.white,
    );

    final scaledTextTheme = _scaleTextTheme(_darkTextTheme, fontSizeScale);

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.gunmetal,

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppPalette.paleAzure),
        titleTextStyle: scaledTextTheme.headlineSmall?.copyWith(
          fontSize: 20 * fontSizeScale,
          fontFamily: fontFamily,
        ),
      ),

      textTheme: scaledTextTheme,

      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        filled: true,
        fillColor: AppPalette.black,
        focusedBorder: _border(primaryColor),
        enabledBorder: _border(AppPalette.darkGray),
        errorBorder: _border(AppPalette.error),
        focusedErrorBorder: _border(AppPalette.error),
        border: _borderNone(),
        hintStyle: TextStyle(color: AppPalette.gray, fontFamily: fontFamily),
        labelStyle: TextStyle(color: primaryColor, fontFamily: fontFamily),
        errorStyle: const TextStyle(
          color: AppPalette.error,
          fontFamily: "Outfit",
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPalette.yaleBlue,
          foregroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16 * fontSizeScale,
            fontFamily: fontFamily,
          ),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: BorderSide(color: primaryColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16 * fontSizeScale,
            fontFamily: fontFamily,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          overlayColor: primaryColor.withValues(alpha: 0.2),
          foregroundColor: primaryColor,
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: fontFamily,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: AppPalette.black,
        elevation: 4,
        shadowColor: primaryColor.withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppPalette.darkGray.withValues(alpha: 0.3)),
        ),
        margin: EdgeInsets.zero,
      ),

      dividerColor: AppPalette.darkGray.withValues(alpha: 0.3),
      iconTheme: IconThemeData(color: primaryColor, size: 24 * fontSizeScale),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.black,
        selectedColor: AppPalette.yaleBlue,
        labelStyle: TextStyle(color: primaryColor, fontFamily: fontFamily),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static const TextTheme _lightTextTheme = TextTheme(
    displayLarge: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.bold,
      fontSize: 32,
    ),
    displayMedium: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.bold,
      fontSize: 28,
    ),
    displaySmall: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.bold,
      fontSize: 24,
    ),
    headlineLarge: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.bold,
      fontSize: 32,
    ),
    headlineMedium: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.w600,
      fontSize: 28,
    ),
    headlineSmall: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.w600,
      fontSize: 24,
    ),
    titleLarge: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.w600,
      fontSize: 20,
    ),
    titleMedium: TextStyle(
      color: AppPalette.gunmetal,
      fontWeight: FontWeight.w500,
      fontSize: 18,
    ),
    bodyLarge: TextStyle(color: AppPalette.gunmetal, fontSize: 16),
    bodyMedium: TextStyle(color: AppPalette.gunmetal, fontSize: 14),
    bodySmall: TextStyle(color: AppPalette.gray, fontSize: 12),
    labelLarge: TextStyle(
      color: AppPalette.gunmetal,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      color: AppPalette.gunmetal,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: TextStyle(
      color: AppPalette.gray,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
  );

  static const TextTheme _darkTextTheme = TextTheme(
    displayLarge: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.bold,
      fontSize: 32,
    ),
    displayMedium: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.bold,
      fontSize: 28,
    ),
    displaySmall: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.bold,
      fontSize: 24,
    ),
    headlineLarge: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.bold,
      fontSize: 32,
    ),
    headlineMedium: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.w600,
      fontSize: 28,
    ),
    headlineSmall: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.w600,
      fontSize: 24,
    ),
    titleLarge: TextStyle(
      color: AppPalette.babyPowder,
      fontWeight: FontWeight.w600,
      fontSize: 20,
    ),
    bodyLarge: TextStyle(color: AppPalette.babyPowder, fontSize: 16),
    bodyMedium: TextStyle(color: AppPalette.lightGray, fontSize: 14),
    bodySmall: TextStyle(color: AppPalette.gray, fontSize: 12),
    labelLarge: TextStyle(
      color: AppPalette.paleAzure,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      color: AppPalette.paleAzure,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  );

  static TextTheme _scaleTextTheme(TextTheme baseTheme, double scale) {
    return baseTheme.copyWith(
      displayLarge: baseTheme.displayLarge?.copyWith(fontSize: 32 * scale),
      displayMedium: baseTheme.displayMedium?.copyWith(fontSize: 28 * scale),
      displaySmall: baseTheme.displaySmall?.copyWith(fontSize: 24 * scale),
      headlineLarge: baseTheme.headlineLarge?.copyWith(fontSize: 32 * scale),
      headlineMedium: baseTheme.headlineMedium?.copyWith(fontSize: 28 * scale),
      headlineSmall: baseTheme.headlineSmall?.copyWith(fontSize: 24 * scale),
      titleLarge: baseTheme.titleLarge?.copyWith(fontSize: 20 * scale),
      titleMedium: baseTheme.titleMedium?.copyWith(fontSize: 18 * scale),
      bodyLarge: baseTheme.bodyLarge?.copyWith(fontSize: 16 * scale),
      bodyMedium: baseTheme.bodyMedium?.copyWith(fontSize: 14 * scale),
      bodySmall: baseTheme.bodySmall?.copyWith(fontSize: 12 * scale),
      labelLarge: baseTheme.labelLarge?.copyWith(fontSize: 16 * scale),
      labelMedium: baseTheme.labelMedium?.copyWith(fontSize: 14 * scale),
      labelSmall: baseTheme.labelSmall?.copyWith(fontSize: 12 * scale),
    );
  }
}
