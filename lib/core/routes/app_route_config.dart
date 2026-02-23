import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/routes/app_route_path.dart';
import 'package:store_app/features/auth/data/cubit/login_cubit.dart';
import 'package:store_app/features/auth/ui/view/login_screen.dart';
import 'package:store_app/features/home/data/cubit/products_cubit.dart';
import 'package:store_app/features/home/ui/view/home_screen.dart';

class AppRouteConfig {
  Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutePath.loginScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<LoginCubit>(
                  create: (context) => LoginCubit(),
                  child: LoginScreen(),
                ));
      case AppRoutePath.homeScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<ProductsCubit>(
                  create: (context) => ProductsCubit()..getAllProducts(),
                  child: HomeScreen(),
                ));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ));
    }
  }
}
