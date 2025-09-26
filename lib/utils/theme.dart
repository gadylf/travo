import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travo/utils/app_color.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: kPrimaryColor,
  scaffoldBackgroundColor: kLightBackground,
  colorScheme: ColorScheme.light(
    primary: kPrimaryColor,
    surface: kLightBackground,
    onSurface: kDarkBackground,
  ),
  textTheme: GoogleFonts.poppinsTextTheme(),
);

// Thème sombre
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: kPrimaryColor,
  scaffoldBackgroundColor: kDarkBackground,
  colorScheme: ColorScheme.dark(
    primary: kPrimaryColor,
    surface: kDarkBackground,
    onSurface: kLightBackground,
  ),
  textTheme: GoogleFonts.poppinsTextTheme().apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  ),
);

extension CustomTextStyles on TextTheme {
  TextStyle get title => TextStyle(fontSize: 30, fontWeight: FontWeight.bold);

  TextStyle get subtitle =>
      TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

  TextStyle get body => TextStyle(fontSize: 12, fontWeight: FontWeight.normal);

  TextStyle get caption => TextStyle(fontSize: 10);
}
