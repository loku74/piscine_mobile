import 'package:calculator_app/constants/screen.dart';
import 'package:flutter/material.dart';

(bool isWide, bool isTall) getScreenType(BuildContext context) {
  final size = MediaQuery.of(context).size;
  return (size.width > screenWideThreshold, size.height > screenTallThreshold);
}
