import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_event.dart';
import 'theme_state.dart';
import '../../storage/preferences_service.dart';
import '../../constants/app_constants.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final PreferencesService _preferencesService;

  ThemeBloc(this._preferencesService)
    : super(const ThemeState(themeMode: ThemeMode.system)) {
    on<LoadThemeEvent>(_onLoadTheme);
    on<ToggleThemeEvent>(_onToggleTheme);
  }

  void _onLoadTheme(LoadThemeEvent event, Emitter<ThemeState> emit) {
    final stored = _preferencesService.getString(AppConstants.themeModeKey);
    final mode = stored == 'dark'
        ? ThemeMode.dark
        : stored == 'light'
        ? ThemeMode.light
        : ThemeMode.system;
    emit(ThemeState(themeMode: mode));
  }

  Future<void> _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    final newMode = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await _preferencesService.setString(
      AppConstants.themeModeKey,
      newMode == ThemeMode.dark ? 'dark' : 'light',
    );
    emit(ThemeState(themeMode: newMode));
  }
}
