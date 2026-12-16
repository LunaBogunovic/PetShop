import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../consts/icon_map.dart';
import '../models/category_model.dart';
import '../providers/products_provider.dart';
import '../screens/category_screen.dart';
import '../screens/inner_screen/tips_screen.dart';
import '../screens/inner_screen/view_recently.dart';
import '../screens/inner_screen/wishlist.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _openCategory(BuildContext context, CategoryModel category) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryScreen(category: category),
      ),
    );
  }

  void _openRoute(BuildContext context, String routeName) {
    Navigator.pop(context);
    Navigator.pushNamed(context, routeName);
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<ProductsProvider>().categories;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.mintDark, AppColors.mint],
              ),
            ),
            child: const Row(
              children: [
                Icon(Icons.pets, color: Colors.white, size: 36),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    AppConstants.appName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Text(
              'KATEGORIJE',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (final category in categories)
            if (category.children.isEmpty)
              ListTile(
                leading: Icon(
                  iconFromName(category.iconName),
                  color: AppColors.mintDark,
                ),
                title: Text(category.name),
                onTap: () => _openCategory(context, category),
              )
            else
              ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                leading: Icon(
                  iconFromName(category.iconName),
                  color: AppColors.mintDark,
                ),
                title: Text(category.name),
                children: [
                  ListTile(
                    contentPadding: const EdgeInsets.only(left: 72, right: 16),
                    title: const Text(
                      'Sve u kategoriji',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.mintDark,
                      ),
                    ),
                    onTap: () => _openCategory(context, category),
                  ),
                  for (final child in category.children)
                    ListTile(
                      contentPadding: const EdgeInsets.only(left: 72, right: 16),
                      title: Text(child.name),
                      onTap: () => _openCategory(context, child),
                    ),
                ],
              ),
          const Divider(height: 24),
          ListTile(
            leading: const Icon(
              Icons.lightbulb_outline,
              color: AppColors.mintDark,
            ),
            title: const Text('Saveti'),
            onTap: () => _openRoute(context, TipsScreen.routeName),
          ),
          ListTile(
            leading: const Icon(
              Icons.favorite_border,
              color: AppColors.mintDark,
            ),
            title: const Text('Omiljeni'),
            onTap: () => _openRoute(context, WishlistScreen.routeName),
          ),
          ListTile(
            leading: const Icon(Icons.history, color: AppColors.mintDark),
            title: const Text('Nedavno pregledano'),
            onTap: () => _openRoute(context, ViewedRecentlyScreen.routeName),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}