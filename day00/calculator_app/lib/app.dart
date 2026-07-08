import 'package:calculator_app/screens/calculator.dart';
import 'package:flutter/cupertino.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      theme: CupertinoThemeData(scaffoldBackgroundColor: CupertinoColors.black),
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
