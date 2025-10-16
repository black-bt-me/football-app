import 'dart:math';
import 'package:flutter/material.dart';
import 'package:football/widgets/welcome_button.dart';
import 'package:football/screens/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final List<String> welcomeImages = [
    "assets/i.jpg",
    "assets/R.jpg",
    "assets/H.jpg",
  ];

  WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset(
            welcomeImages.elementAt(Random().nextInt(welcomeImages.length)),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SafeArea(
            child: Column(
              children: [
                Flexible(
                  flex: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 40.0,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Welcome to Football',
                              style: TextStyle(
                                fontSize: 45.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '\nGet your live scores update in our app⚽\n',
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Spacer(flex: 1),
                WelcomeButton(
                  buttonText: 'Create an account',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
                  // ignore: deprecated_member_use
                  color: Colors.blue.withOpacity(0.8),
                  textColor: Colors.white,
                ),
                Spacer(flex: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
