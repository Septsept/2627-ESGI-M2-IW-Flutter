import 'package:food_app/models/product.dart';
import 'package:food_app/services/product_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:food_app/screens/detail_screen.dart';
import 'package:food_app/screens/scanner_screen.dart';

class BarcodeSearchScreen extends StatefulWidget {
  const BarcodeSearchScreen({super.key});

  @override
  State<BarcodeSearchScreen> createState() => _BarcodeSearchScreenState();
}

class _BarcodeSearchScreenState extends State<BarcodeSearchScreen> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Product? _product;

  Future<void> _search() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;

    final product = await ProductService().fetchProduct(code);
    if (!mounted) return;
    setState(() => _product = product);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }

  Future<void> _scan() async {
    // Ouvre le scanner et attend le code qu'il renvoie (null si on revient)
    final code = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const ScannerScreen()),
    );
    if (code == null) return;

    _codeController.text = code;
    _search(); // et lance la recherche comme le bouton
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recherche par code-barres')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _codeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Entrez un code-barre',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _search,
                icon: const Icon(Icons.search),
                label: const Text('Rechercher'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _scan,
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Scanner'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
