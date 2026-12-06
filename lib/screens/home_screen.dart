import 'package:flutter/material.dart';
import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../data/pet_shop_data.dart';
import 'category_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openCategory(
    BuildContext context, {
    required String title,
    required List<PetProduct> items,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryScreen(
          sectionTitle: title,
          items: items,
        ),
      ),
    );
  }

  Widget _buildSectionTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.mintLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: AppColors.mintDark,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.appName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Text(
              AppConstants.appSubtitle,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTile(
            context,
            title: 'Suva hrana',
            icon: Icons.pets,
            onTap: () => _openCategory(
              context,
              title: 'Suva hrana',
              items: PetShopData.dryFood,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Mokra hrana',
            icon: Icons.restaurant,
            onTap: () => _openCategory(
              context,
              title: 'Mokra hrana',
              items: PetShopData.wetFood,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Poslastice',
            icon: Icons.cookie_outlined,
            onTap: () => _openCategory(
              context,
              title: 'Poslastice',
              items: PetShopData.treats,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Igračke',
            icon: Icons.toys,
            onTap: () => _openCategory(
              context,
              title: 'Igračke',
              items: PetShopData.toys,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Nega',
            icon: Icons.spa,
            onTap: () => _openCategory(
              context,
              title: 'Nega',
              items: PetShopData.care,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Saveti',
            icon: Icons.lightbulb_outline,
            onTap: () => _openCategory(
              context,
              title: 'Saveti',
              items: PetShopData.tips,
            ),
          ),
          _buildSectionTile(
            context,
            title: 'Ostalo',
            icon: Icons.checkroom,
            onTap: () => _openCategory(
              context,
              title: 'Ostalo',
              items: PetShopData.other,
            ),
          ),
        ],
      ),
    );
  }
}