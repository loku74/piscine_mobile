import 'package:flutter/material.dart';

LinearGradient getTemperatureGradient(double minTemp, double maxTemp) {
  const colorStops = [
    (-10, Colors.blueAccent),
    (10, Colors.lightBlue),
    (22, Color(0xFF97DB86)),
    (25, Color(0xFFFFEE8C)),
    (30, Color(0xFFD4A057)),
    (35, Color(0xFFD06464)),
  ];

  final colors = <Color>[
    for (final stop in colorStops)
      if (stop.$1 >= minTemp && stop.$1 <= maxTemp) stop.$2,
  ];

  // Fallback: if the range is narrow enough that no stop falls inside it,
  // bracket it with the nearest stop below and above so we still get a
  // valid 2-color gradient.
  if (colors.isEmpty) {
    final lower = colorStops.lastWhere(
      (stop) => stop.$1 <= minTemp,
      orElse: () => colorStops.first,
    );
    final upper = colorStops.firstWhere(
      (stop) => stop.$1 >= maxTemp,
      orElse: () => colorStops.last,
    );
    colors.addAll([lower.$2, upper.$2]);
  } else if (colors.length == 1) {
    colors.add(colors.first);
  }

  return LinearGradient(
    colors: colors,
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );
}
