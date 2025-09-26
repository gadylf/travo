import 'package:flutter/material.dart';
import 'package:travo/main.dart';
import 'package:travo/screens/login_screen.dart';
import 'package:travo/screens/presentation_screen.dart';
import 'package:travo/screens/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String presentationScreen = '/presentationScreen';
  static const String loginScreen = '/loginScreen';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _createRoute(SplashScreen());
      case presentationScreen:
        return _createRoute(PresentationScreen());
      case loginScreen:
        return _createRoute(LoginScreen());
      default:
        return _createRoute(
          //PresentationScreen
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}

Route _createRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = 0.0;
      const end = 1.0;
      const curve = Curves.easeIn;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      var opacityAnimation = animation.drive(tween);
      return FadeTransition(opacity: opacityAnimation, child: child);
    },
  );
}
