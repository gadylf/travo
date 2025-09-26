import 'package:flutter/material.dart';
import 'package:travo/routes/app_routes.dart';
import 'package:travo/utils/theme.dart';

import '../widgest/primary_button.dart';

class PresentationScreen extends StatefulWidget {
  const PresentationScreen({super.key});

  @override
  State<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends State<PresentationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _translationController;
  late Animation<Offset> _translationAnimation;

  @override
  void initState() {
    super.initState();
    // Initialiser l'AnimationController
    _translationController = AnimationController(
      duration: const Duration(seconds: 1), // Durée de l'animation
      vsync: this,
    );
    // Créer l'animation pour déplacer le container de la droite vers la gauche
    _translationAnimation = Tween<Offset>(
      begin: Offset(1.0, 0.0), // Position de départ (complètement à droite)
      end: Offset(0.2, 0.0),
    ).animate(
      CurvedAnimation(
        parent: _translationController,
        curve: Curves.easeIn, // Courbe d'animation
      ),
    );

    // Lancer l'animation dès l'initialisation
    _translationController.forward();
  }

  @override
  void dispose() {
    _translationController.dispose(); // Ne pas oublier de libérer le controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              SlideTransition(
                position: _translationAnimation,
                child: Container(
                  width: size.width,
                  height: size.height * 0.5,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage('assets/images/hublot.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Book a flight", style: theme.title),
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                      style: theme.body,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: PrimaryButton(
                    text: 'Next',
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.loginScreen);
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
