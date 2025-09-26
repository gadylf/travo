// Couleurs personnalisées
import 'package:flutter/material.dart';

const Color kPrimaryColor = Color(0xFF7B68EE);
const Color kLightBackground = Colors.white;
const Color kDarkBackground = Color(0xFF121212);

// Extension pour les couleurs personnalisées
extension CustomColors on ColorScheme {
  Color get backgroundApp =>
      brightness == Brightness.dark ? kDarkBackground : kLightBackground;

  Color get white =>
      brightness == Brightness.light ? Colors.white : Colors.black;
  Color get primaryApp => kPrimaryColor;
  Color get textPrimary =>
      brightness == Brightness.dark ? Colors.white : Colors.black;
  Color get textSecondary =>
      brightness == Brightness.dark ? Colors.grey[400]! : Colors.grey[800]!;
}
