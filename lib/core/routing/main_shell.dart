// Conteneur principal de l'application
// Affiche la barre de navigation inférieure à 4 onglets et
// bascule entre les écrans correspondants.
import 'package:material_ui/material_ui.dart';

import '../../features/catalog/screens/catalog_screen.dart';
import '../../features/favorites/screens/favorites_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/profile/screens/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  // Index de l'onglet actuellement sélectionné (0 = Accueil).
  int _currentIndex = 0;

  // Liste des écrans associés à chaque onglet.
  // L'ordre doit correspondre à l'ordre des items de la BottomNavigationBar.
  static const List<Widget> _screens = [
    HomeScreen(),
    CatalogScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Affiche l'écran correspondant à l'onglet sélectionné.
      body: _screens[_currentIndex],
      // Barre de navigation inférieure avec 4 onglets.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: 'Catalogue',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}