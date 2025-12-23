import 'package:flutter/material.dart';
import '../models/calculator_model.dart';

class CalculatorViewModel extends ChangeNotifier {
  final CalculatorModel _model = CalculatorModel();

  bool _shouldClearDisplay = false;

  String get display => _model.display;

  void onButtonPressed(String value) {
    if (value == "C") {
      _clear();
    } else if (_isOperator(value)) {
      _handleOperator(value);
    } else if (value == "=") {
      _handleEquals();
    } else if (value == ".") {
      _addDot();
    } else {
      _appendNumber(value);
    }
    notifyListeners();
  }

  bool _isOperator(String v) => ["+", "-", "×", "÷"].contains(v);

  // ---------------- LOGIC ----------------

  void _appendNumber(String value) {
    if (_shouldClearDisplay) {
      _model.display = value;
      _shouldClearDisplay = false;
      return;
    }

    if (_model.display == "0") {
      _model.display = value;
    } else {
      _model.display += value;
    }
  }

  void _addDot() {
    if (_shouldClearDisplay) {
      _model.display = "0.";
      _shouldClearDisplay = false;
      return;
    }

    if (!_model.display.contains(".")) {
      _model.display += ".";
    }
  }

  void _handleOperator(String op) {
    if (_model.display == "Error") return;

    if (_model.operator.isNotEmpty && !_shouldClearDisplay) {
      _handleEquals();
    }

    _model.num1 = double.parse(_model.display);
    _model.operator = op;
    _shouldClearDisplay = true; // wait for next number
  }

  void _handleEquals() {
    if (_model.operator.isEmpty) return;

    _model.num2 = double.parse(_model.display);
    double result = 0;

    switch (_model.operator) {
      case "+":
        result = _model.num1 + _model.num2;
        break;
      case "-":
        result = _model.num1 - _model.num2;
        break;
      case "×":
        result = _model.num1 * _model.num2;
        break;
      case "÷":
        if (_model.num2 == 0) {
          _model.display = "Error";
          _model.operator = "";
          return;
        }
        result = _model.num1 / _model.num2;
        break;
    }

    _model.display = _format(result);
    _model.operator = "";
    _shouldClearDisplay = true;
  }

  String _format(double value) {
    return value % 1 == 0
        ? value.toInt().toString()
        : value.toString();
  }

  void _clear() {
    _model.display = "0";
    _model.num1 = 0;
    _model.num2 = 0;
    _model.operator = "";
    _shouldClearDisplay = false;
  }
}
