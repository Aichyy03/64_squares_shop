import 'package:flutter/material.dart';
import 'screens/discover_screen.dart';

void main() {
  runApp(const SquaresShopApp());
}

class SquaresShopApp extends StatelessWidget {
  const SquaresShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '64 Squares Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Satranç konseptine uygun modern tema
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: DiscoverScreen(),
    );
  }
}
