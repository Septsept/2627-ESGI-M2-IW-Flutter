import 'package:food_app/models/product.dart';
import 'package:food_app/services/app_database.dart';

/// Sauvegarde les produits likés dans la table `liked_products`.
class LikedStorage {
  static const _table = 'liked_products';

  Future<List<Product>> load() async {
    try {
      final db = await AppDatabase.instance.database;
      final rows = await db.query(_table);
      return rows.map(_fromRow).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> insert(Product product) async {
    final db = await AppDatabase.instance.database;
    await db.insert(_table, _toRow(product));
  }

  Future<void> delete(Product product) async {
    final db = await AppDatabase.instance.database;
    await db.delete(_table, where: 'code = ?', whereArgs: [product.code]);
  }

  Map<String, Object?> _toRow(Product product) => {
    'code': product.code,
    'name': product.name,
    'brands': product.brands,
    'image_url': product.imageUrl,
    'nutriscore': product.nutriscore,
    'kcal_100g': product.kcal100g,
    'ingredients': product.ingredients,
  };

  Product _fromRow(Map<String, Object?> row) => Product(
    code: row['code'] as String,
    name: row['name'] as String?,
    brands: row['brands'] as String?,
    imageUrl: row['image_url'] as String?,
    nutriscore: row['nutriscore'] as String?,
    kcal100g: (row['kcal_100g'] as num?)?.toDouble(),
    ingredients: row['ingredients'] as String?,
  );
}
