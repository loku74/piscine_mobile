import 'package:flutter/material.dart';

class FeelingRow extends StatelessWidget {
  final String emoji;
  final int percentage;
  final Color barColor;

  const FeelingRow({
    super.key,
    required this.emoji,
    required this.percentage,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 32,
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text(emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(
                children: [
                  Container(height: 10, color: colorScheme.surface),
                  FractionallySizedBox(
                    widthFactor: (percentage.clamp(0, 100)) / 100,
                    child: Container(height: 10, color: barColor),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 44,
            child: Text(
              "$percentage%",
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
