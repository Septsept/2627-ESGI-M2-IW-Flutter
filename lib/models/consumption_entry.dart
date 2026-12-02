import 'package:food_app/models/product.dart';

class ConsumptionEntry {
  const ConsumptionEntry({
    required this.product,
    required this.grams,
    required this.calories,
  });

  final Product product;
  final double grams;
  final double calories;

  factory ConsumptionEntry.fromProduct(Product product, double grams) {
    return ConsumptionEntry(
      product: product,
      grams: grams,
      calories: (product.kcal100g ?? 0) * grams / 100,
    );
  }
}
