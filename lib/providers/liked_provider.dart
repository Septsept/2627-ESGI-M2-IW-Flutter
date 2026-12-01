import 'package:food_app/models/product.dart';
import 'package:material_ui/material_ui.dart';

class LikedModel extends ChangeNotifier {
  final Map<String, Product> _items = {};

  List<Product> get items => _items.values.toList();

  int get count => _items.length;

  bool isLiked(Product product) => _items.containsKey(product.code);

  void add(Product product) {
    if (isLiked(product)) return;
    _items[product.code] = product;
    notifyListeners();
  }

  void remove(Product product) {
    if (_items.remove(product.code) != null) {
      notifyListeners();
    }
  }
}
