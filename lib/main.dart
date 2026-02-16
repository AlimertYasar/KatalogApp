import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'widgets/cart_scope.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CartScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mini Katalog',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
