import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'consts/app_constants.dart';
import 'consts/app_theme.dart';
import 'providers/products_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NoaPetShopApp());
}

class NoaPetShopApp extends StatelessWidget {
  const NoaPetShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsProvider()..fetchAll()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}