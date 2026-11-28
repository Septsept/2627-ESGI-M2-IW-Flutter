import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.onTap});

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(
          product.thumbnail,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
        ),
        title: Text(product.title),
        subtitle: Text(product.formattedPrice),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, size: 16, color: Colors.amber),
            Text(product.rating.toStringAsFixed(1)),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
