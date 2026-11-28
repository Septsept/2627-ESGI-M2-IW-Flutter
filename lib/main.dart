import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/cart_model.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const ComptoirApp(),
    ),
  );
}

class ComptoirApp extends StatelessWidget {
  const ComptoirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comptoir',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ProductListScreen(),
    );
  }
}
