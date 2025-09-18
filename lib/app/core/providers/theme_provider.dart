import  'package:flutter/material.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'providers.dart';
import  'local_storage_provider.dart';

// Theme State
class ThemeState {
  final ThemeMode themeMode;
  final bool isDarkMode;

  const ThemeState({
    this.themeMode = ThemeMode.system,
    this.isDarkMode = false,
  });

  ThemeState copyWith({
    ThemeMode? themeMode,
    bool? isDarkMode,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}

// Theme Notifier
class ThemeNotifier extends StateNotifier<ThemeState> {
  final StorageService _storageService;

  ThemeNotifier(this._storageService) : super(const ThemeState()) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final themeModeString = await _storageService.getThemeMode();
    if (themeModeString != null) {
      final themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.name == themeModeString,
        orElse: () => ThemeMode.system,
      );
      state = state.copyWith(
        themeMode: themeMode,
        isDarkMode: themeMode == ThemeMode.dark,
      );
    }
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await _storageService.saveThemeMode(themeMode.name);
    state = state.copyWith(
      themeMode: themeMode,
      isDarkMode: themeMode == ThemeMode.dark,
    );
  }

  Future<void> toggleTheme() async {
    final newThemeMode = state.isDarkMode ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(newThemeMode);
  }
}

// Theme Provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return ThemeNotifier(storageService);
});
