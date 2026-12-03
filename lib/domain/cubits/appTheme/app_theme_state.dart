part of 'app_theme_cubit.dart';

enum AppTheme {
  LIGHT,
  DARK;

  AppTheme toggle() => this == AppTheme.LIGHT ? AppTheme.DARK : AppTheme.LIGHT;
  bool isDarkMode() => this == AppTheme.DARK;
  Icon getIcon() => this == AppTheme.LIGHT
      ? const Icon(Icons.light_mode, size: 25.0)
      : const Icon(Icons.dark_mode, size: 25.0);

  ThemeData getThemeData() {
    final TextTheme textTheme = (this == AppTheme.DARK
            ? Typography.whiteMountainView
            : Typography.blackMountainView)
        .apply(fontFamily: 'Raleway');

    switch (this) {
      case DARK:
        return ThemeData(
            useMaterial3: true,
            fontFamily: 'Raleway',
            textTheme: textTheme,
            scaffoldBackgroundColor: Colors.black,
            colorScheme: const ColorScheme(
                brightness: Brightness.dark,
                primary: Colors.blueGrey,
                onPrimary: Colors.white,
                secondary: Colors.white,
                onSecondary: Colors.black,
                error: Colors.redAccent,
                onError: Colors.black,
                surface: Colors.black,
                onSurface: Colors.white));
      case AppTheme.LIGHT:
        return ThemeData(
            useMaterial3: true,
            fontFamily: 'Raleway',
            textTheme: textTheme,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: const ColorScheme(
                brightness: Brightness.light,
                primary: Colors.blueAccent,
                onPrimary: Colors.white,
                secondary: Colors.blue,
                onSecondary: Colors.white,
                error: Colors.red,
                onError: Colors.white,
                surface: Colors.white,
                onSurface: Colors.black));
    }
  }
}

class AppThemeState {
  final AppTheme appTheme;

  const AppThemeState({required this.appTheme});

  factory AppThemeState.init({ SharedPreferences? prefs}) {
    AppTheme appTheme;
    if(prefs==null){
      appTheme = AppTheme.DARK;
    }else{
      switch (prefs.getBool('isLightMode')) {
        case true:
          appTheme = AppTheme.LIGHT;
        case false || null:
          appTheme = AppTheme.DARK;
      }
    }

    return AppThemeState(appTheme: appTheme);
  }
  Color isDarkModeColor() =>
      appTheme.isDarkMode() ? Colors.white : Colors.black;

  AppThemeState copyWitch({required AppTheme? appTheme}) =>
      AppThemeState(appTheme: appTheme ?? this.appTheme);
}
