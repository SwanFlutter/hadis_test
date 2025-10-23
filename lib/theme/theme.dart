import 'package:flutter/material.dart';

const Color primaryColor = Color.fromARGB(255, 241, 235, 228);
const Color backgroundColor = Colors.white;
const Color surfaceColor = Color.fromARGB(255, 241, 235, 228);
const Color iconColor = Color(0xFF958D82);
ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
  ).copyWith(surface: surfaceColor),
  scaffoldBackgroundColor: backgroundColor,
  iconTheme: IconThemeData(color: iconColor),
);
//______________________________________________________________
const Color darkPrimaryColor = Color.fromARGB(255, 27, 20, 13);
const Color darkOnPrimaryColor = Color.fromARGB(255, 158, 95, 33);
const Color darkBackgroundColor = Color(0xFF070400);
const Color darkSurfaceColor = Color.fromARGB(82, 15, 241, 32);
const Color darkOnSurfaceColor = Color.fromARGB(255, 255, 255, 255);
const Color darkIconColor = Color(0xFFFFFFFF);
const Color onSecondary = Color(0xFF958D82);
const Color secondary = Color(0xFF1B1409);
const Color onError = Color(0xFFFFFFFF);
const Color error = Color(0xFFCD4C4C);

ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme(
    onSecondary: onSecondary,
    secondary: secondary,
    surface: darkSurfaceColor,
    onSurface: darkOnSurfaceColor,
    onPrimary: darkOnPrimaryColor,
    primary: darkPrimaryColor,
    onError: onError,
    error: error,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: darkBackgroundColor,
  iconTheme: IconThemeData(color: darkIconColor),
);