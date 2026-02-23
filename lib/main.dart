import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_app/core/routes/app_route_config.dart';
import 'package:store_app/core/routes/app_route_path.dart';
import 'package:store_app/features/home/ui/view/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: GoogleFonts.inter().fontFamily,
        scaffoldBackgroundColor: Colors.white,
      ),
      // home: const HomeScreen(),
      initialRoute: AppRoutePath.homeScreen,
      onGenerateRoute: (setting) => AppRouteConfig().onGenerateRoute(setting),
    );
  }
}
