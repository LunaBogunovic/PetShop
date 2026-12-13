import 'package:flutter/material.dart';
import 'app_colors.dart';

class PromoBanner {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;

  const PromoBanner({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });
}

class AppConstants {
  AppConstants._();

  static const String appName = 'Noa Pet Shop';
  static const String appSubtitle = 'Pet shop';

  static const List<PromoBanner> banners = [
    PromoBanner(
      title: 'Dobrodošli u Noa Pet Shop',
      subtitle: 'Sve za vašeg ljubimca na jednom mestu',
      color: AppColors.mintDark,
      icon: Icons.pets,
    ),
    PromoBanner(
      title: 'Nova ponuda',
      subtitle: 'Pogledajte najnovije proizvode',
      color: AppColors.peach,
      icon: Icons.new_releases_outlined,
    ),
    PromoBanner(
      title: 'Hrana i poslastice',
      subtitle: 'Za pse, mačke, ribe, ptice i glodare',
      color: Color(0xFF5B9BD5),
      icon: Icons.restaurant,
    ),
  ];
}

//mesto gde cuvamo konstante