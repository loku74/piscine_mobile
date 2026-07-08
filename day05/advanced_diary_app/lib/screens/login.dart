import 'package:advanced_diary_app/auth.dart';
import 'package:advanced_diary_app/widgets/main_action_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 42,
            children: [
              Column(
                crossAxisAlignment: .stretch,
                spacing: 16,
                children: [
                  Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Text(
                        "DIARY_",
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 116),
                        child: Text(
                          "APP",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text("Keep track of your journey."),
                ],
              ),
              Column(
                spacing: 8,
                children: [
                  MainActionButton(
                    iconPath: "assets/icons/google.svg",
                    label: "Log in with Google",
                    onPressed: () async {
                      await signInWithGoogle();
                    },
                  ),
                  MainActionButton(
                    iconPath: "assets/icons/github.svg",
                    label: "Log in with GitHub",
                    style: .primary,
                    onPressed: () async {
                      await signInWithGithub();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
