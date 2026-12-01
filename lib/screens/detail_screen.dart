import 'package:food_app/models/product.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool? _liked;

  void _vote(bool value) {
    setState(() {
      // re click sur le même bouton annule le vote
      _liked = _liked == value ? null : value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.product.imageUrl;

    return Scaffold(
      appBar: AppBar(title: Text(widget.product.formattedTitle)),
      body: Center(
        child: imageUrl == null
            ? const Icon(Icons.fastfood, size: 96)
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image),
              ),
      ),
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(
              _liked == true ? Icons.thumb_up : Icons.thumb_up_outlined,
              color: _liked == true ? Colors.green : null,
            ),
            onPressed: () => _vote(true),
          ),
          IconButton(
            icon: Icon(
              _liked == false ? Icons.thumb_down : Icons.thumb_down_outlined,
              color: _liked == false ? Colors.red : null,
            ),
            onPressed: () => _vote(false),
          ),
        ],
      ),
    );
  }
}
