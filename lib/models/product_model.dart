// Modèle de données pour un produit de la pâtisserie.
// Sert de structure commune entre les données locales (V1) et
// les données Firestore (V2).
class Product {
  // Identifiant unique du produit.
  final String id;

  // Nom affiché du produit.
  final String name;

  // Description courte (utilisée sur les cartes).
  final String shortDescription;

  // Description complète (utilisée sur la page détails).
  final String description;

  // Prix en FCFA.
  final int priceFcfa;

  // Chemin de l'image locale (dans assets/images/) ou URL (V2).
  final String imagePath;

  // Catégorie du produit (gâteau, viennoiserie, etc.).
  final String category;

  // Indique si le produit est actuellement disponible à la vente.
  final bool isAvailable;

  // Ingrédients principaux (utilisés sur la page détails).
  final List<String> ingredients;

  // Indique si le produit est mis en avant sur la page d'accueil.
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.description,
    required this.priceFcfa,
    required this.imagePath,
    required this.category,
    required this.isAvailable,
    required this.ingredients,
    this.isFeatured = false,
  });
}