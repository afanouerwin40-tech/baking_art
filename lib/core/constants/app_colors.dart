// Palette de couleurs de Baking_art
// Centralise toutes les couleurs pour garder une identité visuelle cohérente.
import 'package:material_ui/material_ui.dart';

class AppColors {
  // Constructeur privé : empêche d'instancier cette classe.
  // On utilise uniquement ses constantes via AppColors.chocolateBrown, etc.
  AppColors._();

  // --- Couleurs principales ---
  static const Color chocolateBrown = Color(0xFF4E342E);
  static const Color lightBrown = Color(0xFF6D4C41);

  // --- Fonds ---
  static const Color cream = Color(0xFFFDF6EC);
  static const Color offWhite = Color(0xFFFFFBF5);

  // --- Couleur d'accent ---
  static const Color strawberryRed = Color(0xFFE53935);
  static const Color powderPink = Color(0xFFF8BBD0);

  // --- Textes ---
  static const Color darkGray = Color(0xFF2D2D2D);
  static const Color mediumGray = Color(0xFF6D6D6D);
  static const Color lightGray = Color(0xFFBDBDBD);
}