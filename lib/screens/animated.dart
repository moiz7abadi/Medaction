import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:project/screens/first_screen.dart';

class Animated extends StatelessWidget {
  const Animated({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Center(
        child: Container(
          child: LottieBuilder.asset(
            'images/Animation - 1727524969472.json',
          ),
        ),
      ),
      nextScreen: const FirstScreen(),
    );
  }
}
