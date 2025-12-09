import 'package:flutter/material.dart';
import '../model/calculator_model.dart';

class CalculatorViewModel extends ChangeNotifier {
  final CalculatorModel _model = CalculatorModel();

  String _display = '0';
  String get display => _display;

  void inputNumber(String number) {
    if (_display == '0') {
      _display = number;
    } else {
      _display += number;
    }
    notifyListeners();
  }

  void setOperation(String op) {
    _model.firstNum = double.tryParse(_display) ?? 0;
    _model.operation = op;
    _display = '0';
    notifyListeners();
  }

  void calculateResult() {
    _model.secondNum = double.tryParse(_display) ?? 0;
    double result = _model.calculate();

    // لو عدد صحيح، نحذف .0
    if (result == result.toInt()) {
      _display = result.toInt().toString();
    } else {
      _display = result.toString();
    }

    notifyListeners();
  }

  void clear() {
    _display = '0';
    notifyListeners();
  }
}
