class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final String thumbnail;
  final String? brand;
  final List<String> images;

  const Product({
    required this.id,
    required this.title,
    this.description = '',
    required this.price,
    required this.rating,
    required this.thumbnail,
    this.brand,
    this.images = const [],
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      thumbnail: json['thumbnail'] as String,
      brand: json['brand'] as String?,
      images: (json['images'] as List<dynamic>? ?? []).cast<String>(),
    );
  }

  String get formattedPrice => '${price.toStringAsFixed(2)} USD';

  String get brandLabel => brand ?? 'Sans marque';

  String get mainImage => images.isNotEmpty ? images.first : thumbnail;
}
