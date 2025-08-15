import 'package:flutter/material.dart';

final greenColor = Colors.green.shade600;

final ThemeData lightTheme = ThemeData.light().copyWith(
  brightness: Brightness.light,
  primaryColor: Color(0xFF0164e1),

  // scaffoldBackgroundColor: Colors.white,
  textTheme: TextTheme().copyWith(
    bodyMedium: TextStyle(color: Colors.black, letterSpacing: -0.25),
    bodySmall: TextStyle(color: Colors.black, letterSpacing: -0.25),
    titleLarge: TextStyle(color: Colors.blue, letterSpacing: -0.25),
    titleMedium: TextStyle(color: Colors.black, letterSpacing: -0.25),
    titleSmall: TextStyle(color: Colors.black, letterSpacing: -0.25),
    labelLarge: TextStyle(color: Colors.black, letterSpacing: -0.25),
    labelMedium: TextStyle(color: Colors.black, letterSpacing: -0.25),
    labelSmall: TextStyle(color: Colors.black, letterSpacing: -0.25),
    displayLarge: TextStyle(color: Colors.black, letterSpacing: -0.25),
    displayMedium: TextStyle(color: Colors.black, letterSpacing: -0.25),
    displaySmall: TextStyle(color: Colors.black, letterSpacing: -0.25),
    headlineLarge: TextStyle(color: Colors.black, letterSpacing: -0.25),
    headlineMedium: TextStyle(color: Colors.black, letterSpacing: -0.25),
    headlineSmall: TextStyle(color: Colors.black, letterSpacing: -0.25),
    bodyLarge: TextStyle(color: Colors.black, letterSpacing: -0.25),
  ),
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: Colors.blue,
    secondary: Colors.blue,
    surface: Colors.black.withAlpha(24),
    brightness: Brightness.light,
    surfaceBright: Colors.white,
    onSurface: Colors.black,
  ),
  splashColor: Colors.black.withAlpha(50),
  focusColor: Colors.black.withAlpha(50),
  highlightColor: Colors.black.withAlpha(50),
  // highlightColor: Colors.transparent,
  // highlightColor: Colors.white,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
  ),
  scaffoldBackgroundColor: Color(0xFFf1ede6),
);

final ThemeData darkTheme = ThemeData.dark().copyWith(
  brightness: Brightness.dark,
  primaryColor: Color(0xFF0164e1),
  // scaffoldBackgroundColor: Colors.black,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: Colors.blue,
    secondary: Colors.blue,
    surface: Colors.white.withAlpha(24),
    brightness: Brightness.dark,
    surfaceBright: Colors.black,
    onSurface: Colors.white,
  ),
  textTheme: TextTheme().copyWith(
    bodyMedium: TextStyle(color: Colors.white, letterSpacing: -0.25),
    bodySmall: TextStyle(color: Colors.white, letterSpacing: -0.25),
    titleLarge: TextStyle(color: Colors.white, letterSpacing: -0.25),
    titleMedium: TextStyle(color: Colors.white, letterSpacing: -0.25),
    titleSmall: TextStyle(color: Colors.white, letterSpacing: -0.25),
    labelLarge: TextStyle(color: Colors.white, letterSpacing: -0.25),
    labelMedium: TextStyle(color: Colors.white, letterSpacing: -0.25),
    labelSmall: TextStyle(color: Colors.white, letterSpacing: -0.25),
    displayLarge: TextStyle(color: Colors.white, letterSpacing: -0.25),
    displayMedium: TextStyle(color: Colors.white, letterSpacing: -0.25),
    displaySmall: TextStyle(color: Colors.white, letterSpacing: -0.25),
    headlineLarge: TextStyle(color: Colors.white, letterSpacing: -0.25),
    headlineMedium: TextStyle(color: Colors.white, letterSpacing: -0.25),
    headlineSmall: TextStyle(color: Colors.white, letterSpacing: -0.25),
    bodyLarge: TextStyle(color: Colors.white, letterSpacing: -0.25),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF1f2630),
  ),
  splashColor: Colors.white.withAlpha(50),
  focusColor: Colors.white.withAlpha(50),
  highlightColor: Colors.white.withAlpha(50),
  // highlightColor: Colors.transparent,

  // highlightColor: Colors.black,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
  ),
  // scaffoldBackgroundColor: Colors.grey.shade900,
  scaffoldBackgroundColor: const Color(0xFF1f2630),
  // scaffoldBackgroundColor: Colors.black,
);

class Spacing {
  static const double xSmall = 4;
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
}

class Constant {
  static const List<Color> gradientColors = [
    Color(0xFFFF416C),
    Color(0xFFFF4B2B),
  ];

  static const List<Color> gradientBlue = [
    Color(0xFF2948ff),
    Color(0xFF396afc),
  ];

  static const List<Color> gradientRed = [Color(0xFF93291E), Color(0xFFED213A)];

  static const List<Color> gradientGreen = [
    Color(0xFF217e22),
    Color(0xFF61a110),
  ];

  static const Color green = Color(0xFF058A3A);
  static const Color red = Color(0xFFc40108);
  static const Color orange = Color(0xFFf57c00);
  static const Color blue = Color(0xFF2948ff);
}
