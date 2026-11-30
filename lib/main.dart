import 'package:material_ui/material_ui.dart';
import 'package:rick_and_morty_index/models/character.dart';
import 'package:rick_and_morty_index/widgets/character_card.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final dummy = Character.fromJson({
      'id': 1,
      'name': 'Rick Sanchez',
      'status': 'Alive',
      'species': 'Human',
      'type': '',
      'gender': 'Male',
      'origin': {
        'name': 'Earth (C-137)',
        'url': 'https://rickandmortyapi.com/api/location/1',
      },
      'location': {
        'name': 'Citadel of Ricks',
        'url': 'https://rickandmortyapi.com/api/location/3',
      },
      'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
      'episode': [
        'https://rickandmortyapi.com/api/episode/1',
        'https://rickandmortyapi.com/api/episode/2',
      ],
      'url': 'https://rickandmortyapi.com/api/character/1',
      'created': '2017-11-04T18:48:46.250Z',
    });

    return MaterialApp(
      title: 'Projet Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: Scaffold(
        body: Center(
          // La carte utilise un Expanded : elle a besoin d'une hauteur bornée.
          child: SizedBox(
            width: 220,
            height: 290,
            child: CharacterCard(
              character: dummy,
              isFavorite: false,
              onTap: () {},
              onFavoriteToggle: () {},
            ),
          ),
        ),
      ),
    );
  }
}
