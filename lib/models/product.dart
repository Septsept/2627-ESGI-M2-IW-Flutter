class Product {
  final String code;
  final String? name;
  final String? brands;
  final String? imageUrl;
  final String? nutriscore;
  final double? kcal100g;
  final String? ingredients;

  const Product({
    required this.code,
    this.name,
    this.brands,
    this.imageUrl,
    this.nutriscore,
    this.kcal100g,
    this.ingredients,
  });

  String get formattedTitle =>
      '${name ?? 'Produit sans nom'} by ${brands ?? 'marque inconnue'}';

  /// Petite description construite à partir des infos disponibles.
  String get formattedDescription {
    final parts = <String>[];

    if (nutriscore != null) {
      parts.add(
        'Nutri-Score ${nutriscore!.toUpperCase()} : ${_nutriscoreLabel()}',
      );
    }
    if (kcal100g != null) {
      parts.add('${kcal100g!.round()} kcal / 100 g');
    }
    if (ingredients != null && ingredients!.isNotEmpty) {
      parts.add('Ingrédients : $ingredients');
    }

    return parts.isEmpty ? 'Aucune information disponible' : parts.join('\n');
  }

  /// Construit un Product à partir du JSON de l'API Open Food Facts.
  factory Product.fromJson(Map<String, dynamic> json) {
    final nutriments = json['nutriments'] as Map<String, dynamic>?;

    // L'API peut renvoyer "unknown" ou "not-applicable" : on ne garde que a à e
    final grade = json['nutriscore_grade'] as String?;
    const validGrades = ['a', 'b', 'c', 'd', 'e'];

    return Product(
      code: json['code'] as String,
      name: json['product_name'] as String?,
      brands: json['brands'] as String?,
      imageUrl: json['image_front_small_url'] as String?,
      nutriscore: validGrades.contains(grade) ? grade : null,
      kcal100g: (nutriments?['energy-kcal_100g'] as num?)?.toDouble(),
      ingredients:
          (json['ingredients_text_fr'] as String?) ??
          (json['ingredients_text'] as String?),
    );
  }

  String _nutriscoreLabel() {
    switch (nutriscore!.toLowerCase()) {
      case 'a':
        return 'excellent';
      case 'b':
        return 'bon';
      case 'c':
        return 'moyen';
      case 'd':
        return 'à limiter';
      case 'e':
        return 'à consommer rarement';
      default:
        return 'inconnu';
    }
  }
}
