import 'package:flutter/material.dart';

/// Design tokens for Food Ordering Hermana (PHP currency).
const double kRadiusSmall = 12;
const double kRadiusMedium = 16;
const double kRadiusLarge = 20;
const double kPaddingScreen = 24;
const double kPaddingCard = 20;

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE65100),
    brightness: Brightness.light,
    primary: const Color(0xFFE65100),
    secondary: const Color(0xFFEF6C00),
  ),
  scaffoldBackgroundColor: const Color(0xFFFAFAF9),
  appBarTheme: AppBarTheme(
    centerTitle: true,
    elevation: 0,
    scrolledUnderElevation: 1,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black87,
    titleTextStyle: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Colors.black87,
      letterSpacing: -0.3,
    ),
    iconTheme: const IconThemeData(size: 24, color: Colors.black87),
  ),
  cardTheme: CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusMedium)),
    color: Colors.white,
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
      elevation: 0,
      textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
      textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: const TextStyle(fontWeight: FontWeight.w500),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusSmall),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusSmall),
      borderSide: const BorderSide(color: Color(0xFFE65100), width: 2),
    ),
    filled: true,
    fillColor: Colors.grey.shade50,
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    labelStyle: TextStyle(color: Colors.grey.shade700, fontSize: 15),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: const Color(0xFFE65100),
    foregroundColor: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  listTileTheme: ListTileThemeData(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
  ),
  chipTheme: ChipThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  ),
  dividerTheme: DividerThemeData(color: Colors.grey.shade200, thickness: 1),
  snackBarTheme: SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
  ),
  textTheme: TextTheme(
    headlineSmall: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22, letterSpacing: -0.5),
    titleLarge: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
    titleMedium: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    bodyLarge: TextStyle(fontSize: 16, color: Colors.grey.shade800, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, color: Colors.grey.shade700, height: 1.4),
    labelLarge: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
  ),
);
