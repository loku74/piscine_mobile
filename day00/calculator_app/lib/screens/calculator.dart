import 'package:calculator_app/state/calculator_state.dart';
import 'package:calculator_app/utils/getScreenType.dart';
import 'package:calculator_app/widgets/calculator_buttons.dart';
import 'package:calculator_app/widgets/calculator_display.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final state = CalculatorState();

  final String validKeys = "0123456789+-*/,";
  final numpadMap = {
    LogicalKeyboardKey.numpad0: '0',
    LogicalKeyboardKey.numpad1: '1',
    LogicalKeyboardKey.numpad2: '2',
    LogicalKeyboardKey.numpad3: '3',
    LogicalKeyboardKey.numpad4: '4',
    LogicalKeyboardKey.numpad5: '5',
    LogicalKeyboardKey.numpad6: '6',
    LogicalKeyboardKey.numpad7: '7',
    LogicalKeyboardKey.numpad8: '8',
    LogicalKeyboardKey.numpad9: '9',
    LogicalKeyboardKey.numpadAdd: '+',
    LogicalKeyboardKey.numpadSubtract: '-',
    LogicalKeyboardKey.numpadMultiply: '*',
    LogicalKeyboardKey.numpadDivide: '/',
  };

  void _handleKey(LogicalKeyboardKey key) {
    final label = key.keyLabel;

    if (numpadMap.containsKey(key)) {
      state.addToExpression(numpadMap[key]!);
    } else if (validKeys.contains(label)) {
      state.addToExpression(label);
    } else if (key == LogicalKeyboardKey.backspace) {
      state.deleteLast();
    } else if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      state.evaluate();
    } else if (key == LogicalKeyboardKey.keyC) {
      state.clearEntry();
    } else if (key == LogicalKeyboardKey.keyA) {
      state.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final (isWide, isTall) = getScreenType(context);

    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent || event is KeyRepeatEvent) {
          _handleKey(event.logicalKey);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text(
            'Calculator',
            style: TextStyle(color: CupertinoColors.white),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SizedBox(
                  width: isWide ? 720 : 400,
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 16.0),
                    child: CalculatorDisplay(state: state),
                  ),
                ),
              ),
              CalculatorButtons(state: state),
            ],
          ),
        ),
      ),
    );
  }
}
