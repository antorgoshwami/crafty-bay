import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/data/service/cache/cache_service.dart';
import 'package:flutter/material.dart';

/// Holds the active [AppPalette] and [ThemeMode], persisted in [CacheService].
class ThemeProvider extends ChangeNotifier {
  ThemeProvider()
    : _palette = AppPalette.fromName(CacheService.themePalette),
      _themeMode = _parseMode(CacheService.themeMode);

  AppPalette _palette;
  AppPalette get palette => _palette;

  ThemeMode _themeMode;
  ThemeMode get themeMode => _themeMode;

  bool get isDark => _themeMode == ThemeMode.dark;

  static ThemeMode _parseMode(String? name) {
    return switch (name) {
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
  }

  void setPalette(AppPalette palette) {
    if (_palette == palette) return;
    _palette = palette;
    CacheService.saveThemePalette(palette.name);
    notifyListeners();
  }

  void toggleThemeMode() {
    setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    CacheService.saveThemeMode(mode.name);
    notifyListeners();
  }
}
