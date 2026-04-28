import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/core/storege/secure_storage_service.dart';
import 'package:weather_stage_2_test/core/theme/app_theme.dart';
import 'theme_state.dart';

@injectable
class ThemeCubit extends Cubit<ThemeState> {
  final SecureStorageService storage;

  ThemeCubit(this.storage) : super(const ThemeState());

  Future<void> loadTheme() async {
    final savedTheme = await storage.getThemeMode();
    final savedPalette = await storage.getThemePalette();
    final palette = AppThemePalette.values.firstWhere(
      (item) => item.name == savedPalette,
      orElse: () => AppThemePalette.ocean,
    );

    if (savedTheme == 'light') {
      emit(ThemeState(themeMode: ThemeMode.light, palette: palette));
    } else if (savedTheme == 'dark') {
      emit(ThemeState(themeMode: ThemeMode.dark, palette: palette));
    } else {
      emit(ThemeState(themeMode: ThemeMode.system, palette: palette));
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    await storage.saveThemeMode(mode.name);
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> setPalette(AppThemePalette palette) async {
    await storage.saveThemePalette(palette.name);
    emit(state.copyWith(palette: palette));
  }
}
