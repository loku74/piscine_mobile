import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: ToggleContent())),
    );
  }
}

class ToggleContent extends StatefulWidget {
  const ToggleContent({super.key});

  @override
  State<ToggleContent> createState() => _ToggleContentState();
}

class _ToggleContentState extends State<ToggleContent> {
  bool _toggle = false;
  String _text = "Press the button below";

  void _handleButtonPress() {
    setState(() {
      if (_toggle) {
        _text = "Press the button below";
      } else {
        _text = "Hello, World!";
      }
      _toggle = !_toggle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 16,
      children: [
        Text(_text),
        CupertinoButton.filled(
          onPressed: _handleButtonPress,
          color: CupertinoColors.systemBlue,
          child: const Text("Click me"),
        ),
      ],
    );
  }
}
