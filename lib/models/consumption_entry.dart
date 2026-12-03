import 'package:food_app/models/product.dart';

class ConsumptionEntry {
  const ConsumptionEntry({
    this.id,
    required this.product,
    required this.grams,
    required this.calories,
    required this.date,
  });

  /// Identifiant dans la base ; `null` tant que l'entrée n'est pas enregistrée.
  final int? id;
  final Product product;
  final double grams;
  final double calories;
  final DateTime date;

  factory ConsumptionEntry.fromProduct(Product product, double grams) {
    return ConsumptionEntry(
      product: product,
      grams: grams,
      calories: (product.kcal100g ?? 0) * grams / 100,
      date: DateTime.now(),
    );
  }

  String get dayKey => date.toIso8601String().substring(0, 10);

  ConsumptionEntry withId(int id) => ConsumptionEntry(
    id: id,
    product: product,
    grams: grams,
    calories: calories,
    date: date,
  );

  /// Ligne de la table `consumption_entries` (sans `id`, donné par la base).
  Map<String, Object?> toRow() => {
    'code': product.code,
    'name': product.name,
    'grams': grams,
    'calories': calories,
    'date': date.toIso8601String(),
  };

  /// Pour relire une ligne de la table `consumption_entries`.
  factory ConsumptionEntry.fromRow(Map<String, Object?> row) {
    return ConsumptionEntry(
      id: row['id'] as int,
      product: Product(
        code: row['code'] as String,
        name: row['name'] as String?,
      ),
      grams: (row['grams'] as num).toDouble(),
      calories: (row['calories'] as num).toDouble(),
      date: DateTime.parse(row['date'] as String),
    );
  }
}
