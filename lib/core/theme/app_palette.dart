import 'package:flutter/material.dart';

class AppPalette {
  // Primary Colors
  static const Color paleAzure = Color(0xFF6CCFF6);
  static const Color gunmetal = Color(0xFF001011);
  static const Color gray = Color(0xFF757780);
  static const Color babyPowder = Color(0xFFFFFFFC);
  static const Color yellowGreen = Color(0xFF98CE00);

  // Additional Colors
  static const Color yaleBlue = Color(0xFF043565);
  static const Color yellow = Color(0xFFF1D302);
  static const Color red = Color(0xFFC1292E);

  // Base Colors
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFEAEAEA);
  static const Color darkGray = Color(0xFF989898);

  // Semantic Colors
  static const Color error = Color(0xFFE53170);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF8906);
  static const Color info = paleAzure;

  // Gradients using your colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [paleAzure, yaleBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [yellowGreen, yellow],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Available themes
  static const List<Color> availablePrimaryColors = [
    paleAzure,
    yaleBlue,
    yellowGreen,
    yellow,
    red,
    gunmetal,
  ];
}

// Extension for easy color access
extension AppPaletteExtension on BuildContext {
  AppPaletteColors get colors => AppPaletteColors.of(this);
}

class AppPaletteColors {
  final Brightness brightness;

  AppPaletteColors({required this.brightness});

  factory AppPaletteColors.of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return AppPaletteColors(brightness: brightness);
  }

  // Dynamic colors based on theme
  Color get primary => brightness == Brightness.light
      ? AppPalette.paleAzure
      : AppPalette.yaleBlue;

  Color get secondary => brightness == Brightness.light
      ? AppPalette.yellowGreen
      : AppPalette.yellow;

  Color get background => brightness == Brightness.light
      ? AppPalette.babyPowder
      : AppPalette.gunmetal;

  Color get surface =>
      brightness == Brightness.light ? AppPalette.white : AppPalette.black;

  Color get text => brightness == Brightness.light
      ? AppPalette.gunmetal
      : AppPalette.babyPowder;

  Color get textSecondary =>
      brightness == Brightness.light ? AppPalette.gray : AppPalette.lightGray;
}
