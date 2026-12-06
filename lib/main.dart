import 'package:flutter/material.dart';
import 'consts/app_constants.dart';
import 'consts/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NoaPetShopApp());
}

class NoaPetShopApp extends StatelessWidget {
  const NoaPetShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}