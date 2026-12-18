import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const _seed = Color.fromARGB(255, 3, 163, 147);
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seed),
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      shape: StadiumBorder(),
    ),
  );
}
