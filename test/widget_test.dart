import 'package:flutter_test/flutter_test.dart';

import 'package:comptoir/models/product.dart';
import 'package:comptoir/providers/cart_model.dart';

void main() {
  const lampe = Product(
    id: 1,
    title: 'Lampe',
    price: 39.9,
    rating: 4.5,
    thumbnail: 'https://picsum.photos/id/1/200',
  );

  test('Product.fromJson lit les champs et accepte une marque absente', () {
    final p = Product.fromJson({
      'id': 2,
      'title': 'Fauteuil',
      'price': 149,
      'rating': 4.1,
      'thumbnail': 'https://example.com/t.png',
    });
    expect(p.price, 149.0);
    expect(p.brand, isNull);
    expect(p.brandLabel, 'Sans marque');
    expect(p.description, '');
  });

  test('Le panier additionne les quantités et calcule le total', () {
    final cart = CartModel();
    var notifications = 0;
    cart.addListener(() => notifications++);

    cart.add(lampe, 2);
    cart.add(lampe, 1);
    expect(cart.count, 3);
    expect(cart.total, closeTo(119.7, 0.001));

    cart.remove(lampe.id);
    expect(cart.count, 0);
    expect(notifications, 3);
  });
}
