class CharacterPlace {
  final String name;
  final String url;

  const CharacterPlace({required this.name, required this.url});

  factory CharacterPlace.fromJson(Map<String, dynamic> json) {
    return CharacterPlace(
      name: json['name'] as String,
      url: json['url'] as String,
    );
  }

  /// Id du lieu extrait de l'URL (null si "unknown", dont l'url est vide).
  int? get id => url.isEmpty ? null : int.tryParse(url.split('/').last);
}

class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final CharacterPlace origin;
  final CharacterPlace location;
  final String image;
  final List<String> episode;
  final String url;
  final DateTime created;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    required this.created,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      type: json['type'] as String,
      gender: json['gender'] as String,
      origin: CharacterPlace.fromJson(json['origin'] as Map<String, dynamic>),
      location: CharacterPlace.fromJson(
        json['location'] as Map<String, dynamic>,
      ),
      image: json['image'] as String,
      episode: List<String>.from(json['episode'] as List),
      url: json['url'] as String,
      created: DateTime.parse(json['created'] as String),
    );
  }

  /// Nombre d'épisodes où le personnage apparaît.
  int get episodeCount => episode.length;
}
