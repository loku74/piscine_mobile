import 'package:calculator_app/constants/colors.dart';
import 'package:calculator_app/state/calculator_state.dart';
import 'package:calculator_app/widgets/round_filled_button.dart';
import 'package:flutter/cupertino.dart';

class CalculatorButtons extends StatelessWidget {
  final CalculatorState state;
  const CalculatorButtons({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 500;

        if (!isWide) {
          return Padding(
            padding: const EdgeInsetsGeometry.only(bottom: 8.0),
            child: Column(
              spacing: 8.0,
              mainAxisAlignment: .end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      buttonColor: buttonLightGrey,
                      icon: CupertinoIcons.delete_left,
                      onPressed: () {
                        state.deleteLast();
                      },
                    ),
                    RoundFilledButton(
                      label: 'C',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        state.clearEntry();
                      },
                    ),
                    RoundFilledButton(
                      label: 'AC',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        state.clear();
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.divide,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("/");
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '7',
                      onPressed: () {
                        state.addToExpression("7");
                      },
                    ),
                    RoundFilledButton(
                      label: '8',
                      onPressed: () {
                        state.addToExpression("8");
                      },
                    ),
                    RoundFilledButton(
                      label: '9',
                      onPressed: () {
                        state.addToExpression("9");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.xmark,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("*");
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '4',
                      onPressed: () {
                        state.addToExpression("4");
                      },
                    ),
                    RoundFilledButton(
                      label: '5',
                      onPressed: () {
                        state.addToExpression("5");
                      },
                    ),
                    RoundFilledButton(
                      label: '6',
                      onPressed: () {
                        state.addToExpression("6");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.minus,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("-");
                      },
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '1',
                      onPressed: () {
                        state.addToExpression("1");
                      },
                    ),
                    RoundFilledButton(
                      label: '2',
                      onPressed: () {
                        state.addToExpression("2");
                      },
                    ),
                    RoundFilledButton(
                      label: '3',
                      onPressed: () {
                        state.addToExpression("3");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.plus,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("+");
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '42',
                      onPressed: () {
                        state.addToExpression("42");
                      },
                    ),
                    RoundFilledButton(
                      label: '0',
                      onPressed: () {
                        state.addToExpression("0");
                      },
                    ),
                    RoundFilledButton(
                      label: ',',
                      onPressed: () {
                        state.addToExpression(",");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.equal,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.evaluate();
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        } else {
          return Padding(
            padding: EdgeInsetsGeometry.only(bottom: 8.0),
            child: Column(
              spacing: 8.0,
              mainAxisAlignment: .end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '7',
                      onPressed: () {
                        state.addToExpression("7");
                      },
                    ),
                    RoundFilledButton(
                      label: '8',
                      onPressed: () {
                        state.addToExpression("8");
                      },
                    ),
                    RoundFilledButton(
                      label: '9',
                      onPressed: () {
                        state.addToExpression("9");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.delete_left,
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        state.deleteLast();
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.divide,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("/");
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '4',
                      onPressed: () {
                        state.addToExpression("4");
                      },
                    ),
                    RoundFilledButton(
                      label: '5',
                      onPressed: () {
                        state.addToExpression("5");
                      },
                    ),
                    RoundFilledButton(
                      label: '6',
                      onPressed: () {
                        state.addToExpression("6");
                      },
                    ),
                    RoundFilledButton(
                      label: 'C',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        state.clearEntry();
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.xmark,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("*");
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '1',
                      onPressed: () {
                        state.addToExpression("1");
                      },
                    ),
                    RoundFilledButton(
                      label: '2',
                      onPressed: () {
                        state.addToExpression("2");
                      },
                    ),
                    RoundFilledButton(
                      label: '3',
                      onPressed: () {
                        state.addToExpression("3");
                      },
                    ),
                    RoundFilledButton(
                      label: 'AC',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        state.clear();
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.minus,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("-");
                      },
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8.0,
                  children: [
                    RoundFilledButton(
                      label: '42',
                      onPressed: () {
                        state.addToExpression("42");
                      },
                    ),
                    RoundFilledButton(
                      label: '0',
                      onPressed: () {
                        state.addToExpression("0");
                      },
                    ),
                    RoundFilledButton(
                      label: ',',
                      onPressed: () {
                        state.addToExpression(",");
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.equal,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.evaluate();
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.plus,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        state.addToExpression("+");
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
