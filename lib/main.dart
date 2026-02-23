import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(BalajiApp());
}

class BalajiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Balaji Textile & Garments",
      home: HomeScreen(),
    );
  }
}