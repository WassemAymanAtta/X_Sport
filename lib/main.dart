import 'package:flutter/material.dart';
import 'package:x_sport/core/constants/app_colors.dart';
import 'package:x_sport/core/theme/app_theme.dart';
import 'package:x_sport/screens/home/home_screen.dart';
import 'package:x_sport/screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.getTheme(),
      initialRoute: "/splash",
      routes: {
        "/splash": (context) => SplashScreen(),
        "/home": (context) => HomeScreen(),
      },
    );
  }
}
