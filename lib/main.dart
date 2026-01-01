import 'package:flutter/material.dart';
import 'calculator.dart';  // IMPORT AJOUTÉ ICI

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculatrice Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CalculatorScreen(),  // CalculatorScreen EST DÉFINI DANS calculator.dart
    );
  }
}