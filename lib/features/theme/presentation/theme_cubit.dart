import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/core/storege/secure_storage_service.dart';
import 'theme_state.dart';

@injectable
class ThemeCubit extends Cubit<ThemeState> {
  final SecureStorageService storage;

  ThemeCubit(this.storage) : super(const ThemeState());

  Future<void> loadTheme() async {
    final savedTheme = await storage.getThemeMode();

    if (savedTheme == 'light') {
      emit(const ThemeState(themeMode: ThemeMode.light));
    } else if (savedTheme == 'dark') {
      emit(const ThemeState(themeMode: ThemeMode.dark));
    } else {
      emit(const ThemeState(themeMode: ThemeMode.system));
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    await storage.saveThemeMode(mode.name);
    emit(ThemeState(themeMode: mode));
  }

  Future<void> toggleTheme() async {
    final current = state.themeMode;

    if (current == ThemeMode.light) {
      await setTheme(ThemeMode.dark);
    } else {
      await setTheme(ThemeMode.light);
    }
  }
}
