

// lib/core/app_router.dart

import 'package:assessment_task/presentation/screens/login_screen.dart';
import 'package:assessment_task/presentation/screens/news_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String login = '/login';
  static const String news = '/news';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case news:
        return MaterialPageRoute(builder: (_) => const NewsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Page not found')),
          ),
        );
    }
  }
}