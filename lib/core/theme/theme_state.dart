import 'package:flutter/material.dart';

class ThemeState {
  final ThemeMode themeMode;
  final Color primaryColor;
  final String fontFamily;
  final double fontSizeScale;

  const ThemeState({
    required this.themeMode,
    required this.primaryColor,
    required this.fontFamily,
    this.fontSizeScale = 1.0,
  });

  ThemeState copyWith({
    ThemeMode? themeMode,
    Color? primaryColor,
    String? fontFamily,
    double? fontSizeScale,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      primaryColor: primaryColor ?? this.primaryColor,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSizeScale: fontSizeScale ?? this.fontSizeScale,
    );
  }
}
