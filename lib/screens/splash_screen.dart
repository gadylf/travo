import 'package:flutter/material.dart';
import 'package:travo/routes/app_routes.dart';
import 'package:travo/utils/app_color.dart';

import '../widgest/wave_animation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((_) {
      Navigator.pushNamed(context, AppRoutes.presentationScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: colorScheme.primaryApp,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -10,
            bottom: -10,
            child: WaveAnimation(
              begin: 400.0,
              end: 450.0,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),

          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 350.0,
                end: 400.0,
                color: kPrimaryColor,
              ),
            ),
          ),
          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 300.0,
                end: 350.0,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),
          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 250.0,
                end: 300.0,
                color: kPrimaryColor,
              ),
            ),
          ),

          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 200.0,
                end: 250.0,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),

          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 150.0,
                end: 200.0,
                color: kPrimaryColor,
              ),
            ),
          ),

          Positioned(
            top: -10,
            bottom: -10,
            child: Center(
              child: WaveAnimation(
                begin: 100.0,
                end: 150.0,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),

          Center(
            child: Text(
              "Travo",
              style: textTheme.displayLarge!.copyWith(
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
