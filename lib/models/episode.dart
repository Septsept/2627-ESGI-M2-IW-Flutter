class Episode {
  final int id;
  final String name;
  final String airDate;
  final String code;
  final List<String> characters;
  final String url;
  final DateTime created;

  const Episode({
    required this.id,
    required this.name,
    required this.airDate,
    required this.code,
    required this.characters,
    required this.url,
    required this.created,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'] as int,
      name: json['name'] as String,
      airDate: json['air_date'] as String,
      code: json['episode'] as String,
      characters: List<String>.from(json['characters'] as List),
      url: json['url'] as String,
      created: DateTime.parse(json['created'] as String),
    );
  }

  int get characterCount => characters.length;

  /// Saison extraite du code (ex. "S01E03" -> 1).
  int get season => int.parse(code.substring(1, 3));

  /// Numéro d'épisode extrait du code (ex. "S01E03" -> 3).
  int get number => int.parse(code.substring(4, 6));
}
