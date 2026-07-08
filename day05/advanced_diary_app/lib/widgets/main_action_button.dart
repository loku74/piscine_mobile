import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ActionButtonStyle { plain, primary, secondary, destructive }

class _ButtonColors {
  final Color background;
  final Color foreground;
  final Color border;

  const _ButtonColors({
    required this.background,
    required this.foreground,
    required this.border,
  });
}

const Map<ActionButtonStyle, _ButtonColors> _buttonStyleColors = {
  ActionButtonStyle.plain: _ButtonColors(
    background: Colors.white,
    foreground: Color(0xFF323232),
    border: Colors.black26,
  ),
  ActionButtonStyle.primary: _ButtonColors(
    background: Color(0xFF242424),
    foreground: Colors.white,
    border: Colors.white24,
  ),
  ActionButtonStyle.destructive: _ButtonColors(
    background: Color(0xFFF25D3F),
    foreground: Colors.white,
    border: Color(0xFFC4442D),
  ),
};

extension ActionButtonStyleColors on ActionButtonStyle {
  Color get backgroundColor => _buttonStyleColors[this]!.background;
  Color get foregroundColor => _buttonStyleColors[this]!.foreground;
  Color get borderColor => _buttonStyleColors[this]!.border;
}

class MainActionButton extends StatelessWidget {
  final ActionButtonStyle style;
  final String iconPath;
  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double iconSize;
  final double fontSize;
  final VoidCallback onPressed;

  const MainActionButton({
    super.key,
    required this.iconPath,
    required this.label,
    required this.onPressed,
    this.style = ActionButtonStyle.plain,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.iconSize = 24,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: SvgPicture.asset(iconPath, width: iconSize, height: iconSize),
        ),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? style.backgroundColor,
          foregroundColor: foregroundColor ?? style.foregroundColor,
          elevation: 1,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: borderColor ?? style.borderColor, width: 1),
          ),
          textStyle: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
