import 'package:food_app/models/consumption_entry.dart';
import 'package:food_app/models/product.dart';
import 'package:food_app/widgets/barcode_input.dart';
import 'package:food_app/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';

class DailyConsumeScreen extends StatefulWidget {
  const DailyConsumeScreen({super.key});

  @override
  State<DailyConsumeScreen> createState() => _DailyConsumeScreenState();
}

class _DailyConsumeScreenState extends State<DailyConsumeScreen> {
  final _quantityController = TextEditingController();

  Product? _product;
  double? _quantity; // en grammes

  /// Tout ce qui a été ajouté à la journée
  final List<ConsumptionEntry> _entries = [];

  /// Total des calories de la journée : on additionne chaque entrée
  double get _totalCalories =>
      _entries.fold(0, (sum, entry) => sum + entry.calories);

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  void _onProductFound(Product product) {
    setState(() {
      _product = product;
      _quantity = null;
      _quantityController.clear();
    });
  }

  void _onQuantityChanged(String text) {
    // tryParse renvoie null si le texte n'est pas un nombre
    setState(() => _quantity = double.tryParse(text.replaceAll(',', '.')));
  }

  void _addToDay() {
    final product = _product;
    final quantity = _quantity;
    if (product == null || quantity == null || quantity <= 0) return;

    setState(() {
      _entries.add(ConsumptionEntry.fromProduct(product, quantity));
      // On vide le formulaire pour pouvoir ajouter un autre produit
      _product = null;
      _quantity = null;
      _quantityController.clear();
    });
  }

  void _removeEntry(ConsumptionEntry entry) {
    setState(() => _entries.remove(entry));
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;
    final quantity = _quantity;
    final canAdd = quantity != null && quantity > 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Ma consommation du jour')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- Total de la journée ---
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text("Total aujourd'hui"),
                  Text(
                    '${_totalCalories.round()} kcal',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // --- Ajouter un produit ---
          BarcodeInput(onProductFound: _onProductFound),
          if (product != null) ...[
            const SizedBox(height: 24),
            ProductCard(product: product),
            const SizedBox(height: 16),
            if (product.kcal100g == null)
              const Text(
                'Les calories de ce produit ne sont pas renseignées.',
                textAlign: TextAlign.center,
              )
            else ...[
              TextField(
                controller: _quantityController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Quantité',
                  suffixText: 'g',
                ),
                onChanged: _onQuantityChanged,
              ),
              const SizedBox(height: 16),
              Text(
                _caloriesText(product.kcal100g!),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: canAdd ? _addToDay : null,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter à ma journée'),
              ),
            ],
          ],

          // --- Liste de la journée ---
          const SizedBox(height: 32),
          Text(
            'Consommé aujourd\'hui',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (_entries.isEmpty)
            const Text('Rien pour le moment.')
          else
            for (final entry in _entries)
              ListTile(
                title: Text(
                  entry.product.name ?? 'Produit sans nom',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  '${entry.grams.round()} g · ${entry.calories.round()} kcal',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _removeEntry(entry),
                ),
              ),
        ],
      ),
    );
  }

  String _caloriesText(double kcal100g) {
    final quantity = _quantity;
    if (quantity == null) return 'Entrez une quantité';

    final calories = kcal100g * quantity / 100;
    return '${calories.round()} kcal';
  }
}
