import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  void _handleButtonPress() {
    print("Button pressed");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              Text("Press the button below"),
              CupertinoButton.filled(
                onPressed: _handleButtonPress,
                color: CupertinoColors.systemBlue,
                child: Text("Button"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
