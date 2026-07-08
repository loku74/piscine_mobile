import 'package:flutter/cupertino.dart';
import 'package:function_tree/function_tree.dart';

class CalculatorState with ChangeNotifier {
  String helper = '';
  String expression = '0';
  String result = '';

  bool _justEvaluated = false;
  String operators = "+-*/";
  String get operatorWithComma => "$operators.";

  String _toHR(String expression) {
    return expression
        .replaceAll("*", "×")
        .replaceAll("/", "÷")
        .replaceAll(".", ",");
  }

  String _toMath(String expression) {
    return expression
        .replaceAll("×", "*")
        .replaceAll("÷", "/")
        .replaceAll(",", ".");
  }

  int _lastOperatorIndex() {
    for (int i = expression.length - 1; i >= 0; i--) {
      if (operators.contains(_toMath(expression[i]))) {
        return i;
      }
    }
    return -1;
  }

  String _currentNumber() {
    return expression.substring(_lastOperatorIndex() + 1);
  }

  void addToExpression(String value) {
    final lastChar = _toMath(expression[expression.length - 1]);
    final isReset =
        expression == '0' || _justEvaluated || expression == 'undefined';

    switch (value) {
      case ',':
        if (isReset) {
          expression = '0,';
        } else if (operators.contains(lastChar)) {
          expression += '0,';
        } else if (!_currentNumber().contains(',')) {
          expression += ',';
        }

      case '-':
        if (expression == '0' || expression == 'undefined') {
          expression = '-';
        } else if (!expression.endsWith('-')) {
          expression += '-';
        }

      default:
        if (operators.contains(value) && expression != 'undefined') {
          if (!operators.contains(lastChar)) {
            expression += value;
          }
        } else if (!isReset) {
          expression += value;
        } else if (!operators.contains(value)) {
          expression = value;
        }
    }

    _justEvaluated = false;
    expression = _toHR(expression);
    notifyListeners();
  }

  void clear() {
    helper = '';
    expression = '0';
    result = '';
    notifyListeners();
  }

  void deleteLast() {
    if (expression.isNotEmpty && expression != '0') {
      expression = expression.substring(0, expression.length - 1);
    }
    if (expression.isEmpty) {
      expression = '0';
    }
    notifyListeners();
  }

  void clearEntry() {
    int lastOperator = _lastOperatorIndex();

    if (lastOperator == -1) {
      expression = '0';
    } else {
      expression = expression.substring(0, lastOperator + 1);
    }
    notifyListeners();
  }

  void evaluate() {
    final String lastChar = expression[expression.length - 1];

    if (operatorWithComma.contains(_toMath(lastChar)) ||
        !_toMath(expression).contains(RegExp(r'[+\-*/]'))) {
      return;
    }

    final num interpret = _toMath(expression).interpret();
    if (interpret % 1 == 0) {
      result = interpret.truncate().toString();
    } else if (interpret.isNaN || interpret.isInfinite) {
      result = 'undefined';
    } else {
      result = double.parse(interpret.toStringAsPrecision(10)).toString();
    }

    helper = expression;

    expression = _toHR(result);
    _justEvaluated = true;
    notifyListeners();
  }
}
