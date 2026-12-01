import 'package:flutter/rendering.dart';
import 'package:food_app/models/product.dart';

const sampleProducts = [
  Product(
    code: '3017624010701',
    name: 'Nutella',
    brands: 'Ferrero',
    nutriscore: 'E',
    kcal100g: 539,
    ingredients:
        'Sucre, huile de palme, noisettes, lait écrémé en poudre, '
        'cacao maigre, émulsifiant, vanilline',
    imageUrl: "https://images.openfoodfacts.org/images/products/301/762/401/0701/front_de.98.200.jpg",
  ),
  Product(
    code: '5449000000996',
    name: 'Coca-Cola Original',
    brands: 'Coca-Cola',
    nutriscore: 'E',
    kcal100g: 42,
    ingredients:
        'Eau gazéifiée, sucre, colorant caramel, acidifiant acide '
        'phosphorique, arômes naturels, caféine',
    imageUrl: "https://images.openfoodfacts.org/images/products/544/900/021/4911/front_fr.335.400.jpg",
  ),
  Product(
    code: '7622210449283',
    name: 'Prince Goût Chocolat',
    brands: 'LU',
    nutriscore: 'D',
    kcal100g: 467,
    ingredients:
        'Céréales, sucre, huile de palme, cacao maigre, sirop de '
        'glucose, poudre à lever',
    imageUrl: "https://images.openfoodfacts.org/images/products/301/776/075/6198/front_fr.232.400.jpg",
  ),
  Product(
    code: '3068320114453',
    name: 'Eau minérale naturelle',
    brands: 'Evian',
    nutriscore: 'A',
    kcal100g: 0,
    ingredients: 'Eau minérale naturelle',
    imageUrl: "https://images.openfoodfacts.org/images/products/327/408/000/5003/front_fr.1029.400.jpg",
  ),
  Product(
    code: '3033490004743',
    name: 'Yaourt nature',
    brands: 'Danone',
    nutriscore: 'A',
    kcal100g: 56,
    ingredients: 'Lait entier, ferments lactiques',
    imageUrl: "https://images.openfoodfacts.org/images/products/332/977/007/3265/front_fr.74.400.jpg",
  ),
  Product(
    code: '3175680011480',
    name: 'Muesli croustillant au chocolat',
    brands: 'Gerblé',
    nutriscore: 'C',
    kcal100g: 445,
    ingredients:
        'Flocons d\'avoine, sucre, chocolat noir, huile de tournesol, '
        'riz soufflé',
    imageUrl: "https://images.openfoodfacts.org/images/products/316/893/001/0265/front_fr.259.400.jpg",
  ),
  Product(
    code: '3229820129488',
    name: 'Pain de mie complet',
    brands: 'Harrys',
    nutriscore: 'B',
    kcal100g: 250,
    ingredients:
        'Farine de blé complète, eau, sucre, huile de colza, levure, '
        'sel',
    imageUrl: "https://images.openfoodfacts.org/images/products/302/933/002/2428/front_fr.311.400.jpg",
  ),
];

class FakeProductService {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 2));
    return sampleProducts;
  }

  Future<void> load() async {
    try {
      final products = await fetchProducts();
      debugPrint('${products.length} produits');
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }
}
