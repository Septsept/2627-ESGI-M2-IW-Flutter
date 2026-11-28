// Extraits de code des slides qui ne figurent pas tels quels dans l'application.
// Ce fichier sert uniquement à vérifier qu'ils compilent sans dépréciation.
import 'package:material_ui/material_ui.dart';

import 'models/product.dart';

// Partie 2 : variables et types
void variables() {
  var nom = 'Comptoir';
  final prix = 19.99;
  const tva = 0.2;
  int stock = 12;
  bool enPromo = false;
  List<String> tags = ['maison', 'déco'];
  Map<String, int> avis = {'Alice': 4, 'Bob': 5};
  debugPrint('$nom coûte ${prix * (1 + tva)} $stock $enPromo $tags $avis');
}

// Partie 2 : null safety
int? longueurMarque(String? marque) => marque?.length;
String libelle(String? marque) => marque ?? 'Sans marque';

// Partie 3 : anatomie d'un StatefulWidget
class QuantitySelector extends StatefulWidget {
  const QuantitySelector({super.key});
  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  int _quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(onPressed: () => setState(() => _quantity++), icon: const Icon(Icons.add)),
      Text('$_quantity'),
    ]);
  }
}

// Partie 3 : Row, Expanded, Spacer
Widget ligneProduit(String title, String price, String total) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [
        const Icon(Icons.star),
        const SizedBox(width: 8),
        Expanded(child: Text(title)),
        Text(price),
      ]),
      Row(children: [
        const Text('Total'),
        const Spacer(),
        Text(total),
      ]),
    ],
  );
}

// Partie 4 : données en dur et service fictif
const sampleProducts = [
  Product(id: 1, title: 'Lampe de bureau', price: 39.9, rating: 4.5,
      thumbnail: 'https://picsum.photos/id/1/200'),
  Product(id: 2, title: 'Fauteuil', price: 149, rating: 4.1,
      thumbnail: 'https://picsum.photos/id/2/200'),
];

class FakeProductService {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 2));
    return sampleProducts;
  }
}

// Partie 4 : async, await et erreurs
Future<void> load() async {
  try {
    final products = await FakeProductService().fetchProducts();
    debugPrint('${products.length} produits');
  } catch (e) {
    debugPrint('Erreur : $e');
  }
}

// Partie 4 : FutureBuilder
Widget chargement(Future<List<Product>> future) {
  return FutureBuilder<List<Product>>(
    future: future,
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasError) {
        return const Center(child: Text('Erreur de chargement'));
      }
      final products = snapshot.data!;
      return Text('${products.length} produits');
    },
  );
}

// Partie 5 : navigation avec résultat
Future<void> ouvrir(BuildContext context, Route<bool> route) async {
  final added = await Navigator.push<bool>(context, route);
  debugPrint('$added');
}
