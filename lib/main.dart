import 'package:food_app/providers/liked_provider.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => LikedModel(),
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mordu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Couleurs du logo : rouge tomate (#D9402A), encre (#241A16).
        // « fidelity » garde la couleur principale proche du rouge tomate.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD9402A),
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
