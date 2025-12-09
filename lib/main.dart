import 'package:flutter/material.dart';
import 'view/calculator_view.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MVVM Calculator',
      theme: ThemeData.dark(useMaterial3: true),
      home: const CalculatorView(),
    );
  }
}
