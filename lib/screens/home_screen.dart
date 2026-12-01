import 'package:food_app/screens/barcode_search_screen.dart';
import 'package:food_app/screens/liked_products.dart';
import 'package:food_app/screens/product_list_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Écran principal : contient la barre de navigation du bas
/// et affiche l'onglet sélectionné.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const _pages = [
    ProductListScreen(),
    BarcodeSearchScreen(),
    LikedProductsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Produits'),
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Code-barres',
          ),
          NavigationDestination(icon: Icon(Icons.thumb_up), label: 'Likes'),
        ],
      ),
    );
  }
}
