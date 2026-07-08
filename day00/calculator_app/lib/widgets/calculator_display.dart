import 'package:calculator_app/state/calculator_state.dart';
import 'package:calculator_app/utils/getScreenType.dart';
import 'package:flutter/cupertino.dart';

class CalculatorDisplay extends StatelessWidget {
  final CalculatorState state;
  const CalculatorDisplay({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final (isWide, isTall) = getScreenType(context);
    var helperFontSize = 42.0;
    var mainFontSize = 80.0;

    if (isWide) {
      if (isTall) {
        helperFontSize *= 1.2;
        mainFontSize *= 1.2;
      } else {
        helperFontSize *= 0.8;
        mainFontSize *= 0.8;
      }
    }

    double getFontsize(String text, double baseFontSize) {
      if (text.length >= 15) {
        return baseFontSize * 0.42;
      } else if (text.length >= 9) {
        return baseFontSize * 0.64;
      }
      return baseFontSize;
    }

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (state.helper.isNotEmpty)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    state.helper,
                    style: TextStyle(
                      fontSize: getFontsize(
                        state.helper,
                        helperFontSize * 1.42,
                      ),
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  state.expression,
                  style: TextStyle(
                    fontSize: getFontsize(state.result, mainFontSize),
                    color: CupertinoColors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
