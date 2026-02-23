import 'package:flutter/material.dart';
import 'package:store_app/core/routes/app_route_path.dart';
import 'package:store_app/features/auth/view/login_screen.dart';
import 'package:store_app/features/home/ui/view/home_screen.dart';

class AppRouteConfig {


Route onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutePath.loginScreen:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    case AppRoutePath.homeScreen:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    default:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
  }
}
}
