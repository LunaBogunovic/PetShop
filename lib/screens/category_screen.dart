import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/icon_map.dart';
import '../consts/pet_types.dart';
import '../models/category_model.dart';
import '../providers/products_provider.dart';
import '../widgets/chip_row.dart';
import '../widgets/product_card.dart';
import 'inner_screen/product_details.dart';
class CategoryScreen extends StatefulWidget {
  final CategoryModel category;

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int _subIndex = 0; // 0 = "Sve"
  int _petIndex = 0; // 0 = "Svi"

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final category = widget.category;
    final subs = category.children;

    // koje vrste ljubimaca postoje u ovoj kategoriji
    final petTypeKeys = <String>[];
    for (final p in provider.findByCategory(category.slug)) {
      for (final t in p.petTypes) {
        if (!petTypeKeys.contains(t)) petTypeKeys.add(t);
      }
    }

    final selectedSlug =
        _subIndex == 0 ? category.slug : subs[_subIndex - 1].slug;
    final String? petType = _petIndex == 0 ? null : petTypeKeys[_petIndex - 1];
    final items = provider.filterByPetType(
      provider.findByCategory(selectedSlug),
      petType,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          category.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          if (subs.isNotEmpty)
            ChipRow(
              labels: ['Sve', ...subs.map((s) => s.name)],
              selectedIndex: _subIndex,
              onSelected: (i) => setState(() => _subIndex = i),
            ),
          if (petTypeKeys.length > 1)
            ChipRow(
              labels: ['Svi', ...petTypeKeys.map((t) => petTypeLabels[t] ?? t)],
              selectedIndex: _petIndex,
              onSelected: (i) => setState(() => _petIndex = i),
            ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Nema proizvoda.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 260,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: items.length,
                                        itemBuilder: (context, index) {
                      final item = items[index];
                      final catIcon =
                          provider.findCategory(item.categorySlug)?.iconName ??
                              'category';
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailsScreen(product: item),
                          ),
                        ),
                        child: ProductCard(
                          title: item.name,
                          subtitle: item.subtitle,
                          price: item.priceText,
                          badgeText: item.badge,
                          imageUrl: item.imageUrl,
                          fallbackIcon: iconFromName(catIcon),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}