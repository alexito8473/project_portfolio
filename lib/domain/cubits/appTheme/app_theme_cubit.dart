import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_theme_state.dart';

class AppThemeCubit extends Cubit<AppThemeState> {
  AppThemeCubit({required this.prefs})
      : super(AppThemeState.init(prefs: prefs));
  final SharedPreferences? prefs;

  Future<void> changeTheme() async {
    final AppTheme nextTheme = state.appTheme.toggle();
    emit(AppThemeState(appTheme: nextTheme));
    await prefs?.setBool('isLightMode', nextTheme == AppTheme.LIGHT);
  }
}
