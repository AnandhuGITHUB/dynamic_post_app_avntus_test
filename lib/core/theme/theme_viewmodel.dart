import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'theme_state.dart';
import 'app_palette.dart';

part 'theme_viewmodel.g.dart';

@riverpod
class ThemeViewModel extends _$ThemeViewModel {
  @override
  ThemeState build() {
    return const ThemeState(
      themeMode: ThemeMode.light,
      primaryColor: AppPalette.paleAzure,
      fontFamily: 'Outfit',
    );
  }

  void toggleDarkMode(bool value) {
    state = state.copyWith(themeMode: value ? ThemeMode.dark : ThemeMode.light);
  }

  void changeColor(Color color) {
    state = state.copyWith(primaryColor: color);
  }

  void changeFont(String font) {
    state = state.copyWith(fontFamily: font);
  }
}
