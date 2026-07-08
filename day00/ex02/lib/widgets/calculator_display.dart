import 'package:ex02/utils/getScreenType.dart';
import 'package:flutter/cupertino.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final (isWide, isTall) = getScreenType(context);

    var helperFontSize = 42.0;
    var mainFontSize = 84.0;

    if (isWide) {
      if (isTall) {
        helperFontSize *= 1.2;
        mainFontSize *= 1.2;
      } else {
        helperFontSize *= 0.8;
        mainFontSize *= 0.8;
      }
    }

    return Column(
      crossAxisAlignment: .end,
      mainAxisAlignment: .end,
      children: [
        Text(
          "0",
          style: TextStyle(
            fontSize: helperFontSize,
            color: CupertinoColors.systemGrey,
          ),
        ),

        Text(
          "0",
          style: TextStyle(
            fontSize: mainFontSize,
            color: CupertinoColors.white,
          ),
        ),
      ],
    );
  }
}
