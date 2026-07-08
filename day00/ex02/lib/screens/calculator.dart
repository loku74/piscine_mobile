import 'package:ex02/widgets/calculator_buttons.dart';
import 'package:ex02/widgets/calculator_display.dart';
import 'package:flutter/cupertino.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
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
                width: 720,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 16.0),
                  child: CalculatorDisplay(),
                ),
              ),
            ),
            CalculatorButtons(),
          ],
        ),
      ),
    );
  }
}
