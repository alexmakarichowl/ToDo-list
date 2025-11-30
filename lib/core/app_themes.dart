import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_constants.dart'; 


final TextTheme _baseTextTheme = GoogleFonts.montserratTextTheme();

ThemeData buildLightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    
    textTheme: _baseTextTheme.apply(bodyColor: Colors.black87),
    scaffoldBackgroundColor: lightScaffold, 
    appBarTheme: const AppBarTheme(
      backgroundColor: lightScaffold,
      foregroundColor: Colors.black87,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: accentTeal,
      foregroundColor: primaryDarkBackground, 
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      shadowColor: Colors.black12,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}

ThemeData buildDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    textTheme: _baseTextTheme.apply(bodyColor: Colors.white),
    scaffoldBackgroundColor: primaryDarkBackground, 
    appBarTheme: const AppBarTheme(
      backgroundColor: cardDarkColor, 
      foregroundColor: accentTeal, 
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: accentTeal,
      foregroundColor: primaryDarkBackground, 
    ),
    cardTheme: CardThemeData( 
      color: cardDarkColor, 
      shadowColor: Colors.black54,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}