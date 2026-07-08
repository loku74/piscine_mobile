import 'package:calculator_app/constants/colors.dart';
import 'package:calculator_app/utils/getScreenType.dart';
import 'package:flutter/cupertino.dart';

class RoundFilledButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final double size;
  final Color buttonColor;
  final double contentSize;
  final VoidCallback onPressed;

  const RoundFilledButton({
    super.key,
    required this.onPressed,
    this.label,
    this.icon,
    this.size = 90,
    this.buttonColor = buttonGrey,
    this.contentSize = 42,
  }) : assert(
         label != null || icon != null,
         'Provide either a label or an icon',
       );

  @override
  Widget build(BuildContext context) {
    final (isWide, isTall) = getScreenType(context);

    var scaledWidth = size;
    var scaledHeight = size;
    var scaledContentSize = contentSize;

    if (isWide) {
      scaledWidth *= 1.5;
      if (isTall) {
        scaledHeight *= 1.2;
        scaledContentSize *= 1.2;
      } else {
        scaledHeight /= 2;
        scaledContentSize /= 1.5;
      }
    }

    return SizedBox(
      width: scaledWidth,
      height: scaledHeight,
      child: CupertinoButton.filled(
        padding: EdgeInsets.zero,
        color: buttonColor,
        borderRadius: BorderRadius.circular(100.0),
        onPressed: onPressed,
        child: icon != null
            ? Icon(icon, size: scaledContentSize, color: CupertinoColors.white)
            : Text(label!, style: TextStyle(fontSize: scaledContentSize)),
      ),
    );
  }
}
