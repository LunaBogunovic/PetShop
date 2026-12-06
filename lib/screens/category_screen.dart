import 'package:flutter/material.dart';
import '../consts/app_colors.dart';
import '../data/pet_shop_data.dart';
import '../widgets/product_card.dart';

class CategoryScreen extends StatefulWidget {
  final String sectionTitle;
  final List<PetProduct> items;

  const CategoryScreen({
    super.key,
    required this.sectionTitle,
    required this.items,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _selectedSubCategory = 'Sve';

  List<String> get _subCategories {
    final unique = <String>{'Sve'};
    for (final item in widget.items) {
      unique.add(item.subCategory);
    }
    return unique.toList();
  }

  List<PetProduct> get _filteredItems {
    if (_selectedSubCategory == 'Sve') {
      return widget.items;
    }
    return widget.items
        .where((item) => item.subCategory == _selectedSubCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final subCategories = _subCategories;
    final filtered = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.sectionTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          if (subCategories.length > 2)
            SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: subCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final sub = subCategories[index];
                  final isSelected = sub == _selectedSubCategory;
                  return ChoiceChip(
                    label: Text(sub),
                    selected: isSelected,
                    selectedColor: AppColors.mintDark,
                    backgroundColor: AppColors.mintLight,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide.none,
                    onSelected: (_) {
                      setState(() {
                        _selectedSubCategory = sub;
                      });
                    },
                  );
                },
              ),
            ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 260,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                return ProductCard(
                  title: item.title,
                  subtitle: item.subtitle,
                  price: item.price,
                  badgeText: item.badgeText,
                  imageUrl: item.imageUrl,
                  fallbackIcon: item.fallbackIcon,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}