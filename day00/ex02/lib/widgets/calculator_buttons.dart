import 'package:ex02/constants/colors.dart';
import 'package:ex02/widgets/round_filled_button.dart';
import 'package:flutter/cupertino.dart';

class CalculatorButtons extends StatelessWidget {
  const CalculatorButtons({super.key});

  void _logButton(String text) {
    print("button pressed: $text");
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 500;

        if (!isWide) {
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
                      buttonColor: buttonLightGrey,
                      icon: CupertinoIcons.delete_left,
                      onPressed: () {
                        _logButton('delete');
                      },
                    ),
                    RoundFilledButton(
                      label: 'C',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        _logButton('C');
                      },
                    ),
                    RoundFilledButton(
                      label: 'AC',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        _logButton('AC');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.divide,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('divide');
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
                        _logButton('7');
                      },
                    ),
                    RoundFilledButton(
                      label: '8',
                      onPressed: () {
                        _logButton('8');
                      },
                    ),
                    RoundFilledButton(
                      label: '9',
                      onPressed: () {
                        _logButton('9');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.xmark,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('x');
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
                        _logButton('4');
                      },
                    ),
                    RoundFilledButton(
                      label: '5',
                      onPressed: () {
                        _logButton('5');
                      },
                    ),
                    RoundFilledButton(
                      label: '6',
                      onPressed: () {
                        _logButton('6');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.minus,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('-');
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
                        _logButton('1');
                      },
                    ),
                    RoundFilledButton(
                      label: '2',
                      onPressed: () {
                        _logButton('2');
                      },
                    ),
                    RoundFilledButton(
                      label: '3',
                      onPressed: () {
                        _logButton('3');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.plus,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('+');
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
                        _logButton('42');
                      },
                    ),
                    RoundFilledButton(
                      label: '0',
                      onPressed: () {
                        _logButton('0');
                      },
                    ),
                    RoundFilledButton(
                      label: ',',
                      onPressed: () {
                        _logButton(',');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.equal,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('=');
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
                        _logButton('7');
                      },
                    ),
                    RoundFilledButton(
                      label: '8',
                      onPressed: () {
                        _logButton('8');
                      },
                    ),
                    RoundFilledButton(
                      label: '9',
                      onPressed: () {
                        _logButton('9');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.delete_left,
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        _logButton('delete');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.divide,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('/');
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
                        _logButton('4');
                      },
                    ),
                    RoundFilledButton(
                      label: '5',
                      onPressed: () {
                        _logButton('5');
                      },
                    ),
                    RoundFilledButton(
                      label: '6',
                      onPressed: () {
                        _logButton('6');
                      },
                    ),
                    RoundFilledButton(
                      label: 'C',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        _logButton('C');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.xmark,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('x');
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
                        _logButton('1');
                      },
                    ),
                    RoundFilledButton(
                      label: '2',
                      onPressed: () {
                        _logButton('2');
                      },
                    ),
                    RoundFilledButton(
                      label: '3',
                      onPressed: () {
                        _logButton('3');
                      },
                    ),
                    RoundFilledButton(
                      label: 'AC',
                      buttonColor: buttonLightGrey,
                      onPressed: () {
                        _logButton('AC');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.minus,
                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('-');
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
                        _logButton('42');
                      },
                    ),
                    RoundFilledButton(
                      label: '0',
                      onPressed: () {
                        _logButton('0');
                      },
                    ),
                    RoundFilledButton(
                      label: ',',
                      onPressed: () {
                        _logButton(',');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.equal,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('=');
                      },
                    ),
                    RoundFilledButton(
                      icon: CupertinoIcons.plus,

                      buttonColor: CupertinoColors.systemOrange,
                      onPressed: () {
                        _logButton('+');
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
