// Données locales de démonstration pour la V1.

import '../../models/product_model.dart';

class AppData {
  // Constructeur privé : on utilise uniquement les constantes statiques.
  AppData._();

  // Liste des produits de la pâtisserie.
  static const List<Product> products = [
    Product(
      id: 'cake_chocolat',
      name: 'Fondant au chocolat',
      shortDescription: 'Gâteau moelleux au chocolat noir intense',
      description:
          'Un fondant généreux au chocolat noir 70 %, cuit lentement pour '
          'garder un cœur coulant. Parfait pour les amateurs de chocolat.',
      priceFcfa: 8500,
      imagePath: 'assets/images/fondant_chocolat.jpg',
      category: 'Gâteaux',
      isAvailable: true,
      ingredients: ['Chocolat noir', 'Beurre', 'Œufs', 'Sucre', 'Farine'],
      isFeatured: true,
    ),
    Product(
      id: 'cake_fraise',
      name: 'Fraisier',
      shortDescription: 'Génoise, crème mousseline et fraises fraîches',
      description:
          'Un classique français : génoise légère, crème mousseline vanillée '
          'et fraises fraîches de saison. Décoré de pâte d’amande.',
      priceFcfa: 12000,
      imagePath: 'assets/images/fraisier.jpg',
      category: 'Gâteaux',
      isAvailable: true,
      ingredients: ['Fraises', 'Crème', 'Œufs', 'Sucre', 'Farine', 'Amandes'],
      isFeatured: true,
    ),
    Product(
      id: 'cake_vanille',
      name: 'Layer cake vanille',
      shortDescription: 'Trois étages de génoise et crème vanille',
      description:
          'Un layer cake à trois étages, garni d’une crème au beurre à la '
          'vanille de Madagascar. Idéal pour les anniversaires.',
      priceFcfa: 15000,
      imagePath: 'assets/images/layer_cake_vanille.jpg',
      category: 'Gâteaux',
      isAvailable: true,
      ingredients: ['Beurre', 'Œufs', 'Sucre', 'Farine', 'Vanille'],
    ),
    Product(
      id: 'croissant',
      name: 'Croissant pur beurre',
      shortDescription: 'Croissant feuilleté pur beurre',
      description:
          'Un croissant doré et croustillant, préparé avec du beurre de '
          'qualité et feuilleté à la main chaque matin.',
      priceFcfa: 800,
      imagePath: 'assets/images/croissant.jpg',
      category: 'Viennoiseries',
      isAvailable: true,
      ingredients: ['Farine', 'Beurre', 'Levure', 'Lait', 'Sucre', 'Sel'],
      isFeatured: true,
    ),
    Product(
      id: 'pain_chocolat',
      name: 'Pain au chocolat',
      shortDescription: 'Pain au chocolat feuilleté',
      description:
          'Un pain au chocolat doré, fourré de deux barres de chocolat noir.',
      priceFcfa: 1000,
      imagePath: 'assets/images/pain_chocolat.jpg',
      category: 'Viennoiseries',
      isAvailable: true,
      ingredients: ['Farine', 'Beurre', 'Chocolat', 'Levure', 'Lait', 'Sucre'],
    ),
    Product(
      id: 'eclair_chocolat',
      name: 'Éclair au chocolat',
      shortDescription: 'Pâte à choux et crème pâtissière au chocolat',
      description:
          'Un éclair garni d’une crème pâtissière au chocolat, recouvert '
          'd’un glaçage brillant.',
      priceFcfa: 1500,
      imagePath: 'assets/images/eclair_chocolat.jpg',
      category: 'Pâtisseries',
      isAvailable: true,
      ingredients: ['Farine', 'Beurre', 'Œufs', 'Lait', 'Chocolat', 'Sucre'],
    ),
    Product(
      id: 'macaron',
      name: 'Macaron framboise',
      shortDescription: 'Macaron à la framboise',
      description:
          'Un macaron croquant à l’extérieur, fondant à l’intérieur, garni '
          'd’une ganache à la framboise.',
      priceFcfa: 700,
      imagePath: 'assets/images/macaron_framboise.jpg',
      category: 'Pâtisseries',
      isAvailable: true,
      ingredients: ['Poudre d’amandes', 'Sucre glace', 'Blancs d’œufs', 'Framboises'],
    ),
    Product(
      id: 'tarte_citron',
      name: 'Tarte au citron meringuée',
      shortDescription: 'Pâte sablée, citron et meringue',
      description:
          'Une tarte au citron acidulée sur une pâte sablée pur beurre, '
          'couronnée d’une meringue dorée au chalumeau.',
      priceFcfa: 9500,
      imagePath: 'assets/images/tarte_citron.jpg',
      category: 'Tartes',
      isAvailable: true,
      ingredients: ['Farine', 'Beurre', 'Citrons', 'Œufs', 'Sucre'],
    ),
    Product(
      id: 'millefeuille',
      name: 'Mille-feuille vanille',
      shortDescription: 'Feuilletage et crème diplomate vanille',
      description:
          'Un mille-feuille composé de trois feuilletages croustillants et '
          'deux couches de crème diplomate à la vanille.',
      priceFcfa: 3500,
      imagePath: 'assets/images/millefeuille.jpg',
      category: 'Pâtisseries',
      isAvailable: false,
      ingredients: ['Farine', 'Beurre', 'Lait', 'Œufs', 'Vanille', 'Sucre'],
    ),
    Product(
      id: 'brownie',
      name: 'Brownie aux noix',
      shortDescription: 'Brownie fondant aux noix de pécan',
      description:
          'Un brownie dense et fondant, parsemé de noix de pécan torréfiées.',
      priceFcfa: 2000,
      imagePath: 'assets/images/brownie.jpg',
      category: 'Pâtisseries',
      isAvailable: true,
      ingredients: ['Chocolat', 'Beurre', 'Œufs', 'Sucre', 'Farine', 'Noix de pécan'],
    ),
  ];
}