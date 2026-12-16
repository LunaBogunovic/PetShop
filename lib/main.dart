import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'consts/app_constants.dart';
import 'consts/app_theme.dart';
import 'providers/cart_provider.dart';
import 'providers/products_provider.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/root_screen.dart';
import 'screens/search_screen.dart';
import 'providers/user_provider.dart';
import 'providers/wishlist_provider.dart';
import 'screens/inner_screen/wishlist.dart';
import 'providers/viewed_recently_provider.dart';
import 'screens/inner_screen/view_recently.dart';
import 'providers/tips_provider.dart';
import 'screens/inner_screen/tips_screen.dart';
import 'providers/order_provider.dart';
import 'screens/inner_screen/orders_screen.dart';
import 'screens/admin/admin_screen.dart';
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
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => ViewedProdProvider()),
        ChangeNotifierProvider(create: (_) => TipsProvider()..fetchAll()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const RootScreen(),
        routes: {
          RootScreen.routeName: (context) => const RootScreen(),
          SearchScreen.routeName: (context) => const SearchScreen(),
          CartScreen.routeName: (context) => const CartScreen(),
          ProfileScreen.routeName: (context) => const ProfileScreen(),
          WishlistScreen.routeName: (context) => const WishlistScreen(),
          ViewedRecentlyScreen.routeName: (context) => const ViewedRecentlyScreen(),
          TipsScreen.routeName: (context) => const TipsScreen(),
          OrdersScreen.routeName: (context) => const OrdersScreen(),
          AdminScreen.routeName: (context) => const AdminScreen(),
        },
      ),
    );
  }
}