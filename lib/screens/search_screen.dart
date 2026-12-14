import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/icon_map.dart';
import '../consts/pet_types.dart';
import '../providers/products_provider.dart';
import '../widgets/chip_row.dart';
import '../widgets/empty_bag.dart';
import '../widgets/product_card.dart';
import 'inner_screen/product_details.dart';

class SearchScreen extends StatefulWidget {
  static const routeName = '/SearchScreen';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  int _petIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final petKeys = petTypeLabels.keys.toList();
    final String? petType = _petIndex == 0 ? null : petKeys[_petIndex - 1];
    final hasQuery = _query.trim().isNotEmpty || petType != null;
    final results = provider.filterByPetType(
      provider.search(_query.trim(), from: provider.products),
      petType,
    );

    Widget content;
    if (!hasQuery) {
      content = const EmptyBagWidget(
        icon: Icons.search,
        title: 'Pretražite proizvode',
        subtitle: 'Ukucajte naziv proizvoda ili izaberite vrstu ljubimca',
      );
    } else if (results.isEmpty) {
      content = const EmptyBagWidget(
        icon: Icons.search_off,
        title: 'Nema rezultata',
        subtitle: 'Pokušajte sa drugim nazivom',
      );
    } else {
      content = GridView.builder(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 260,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: results.length,
        itemBuilder: (context, index) {
          final item = results[index];
          final iconName =
              provider.findCategory(item.categorySlug)?.iconName ?? 'category';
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
              fallbackIcon: iconFromName(iconName),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pretraga',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _controller,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Pretražite proizvode',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          ChipRow(
            labels: ['Svi', ...petKeys.map((k) => petTypeLabels[k] ?? k)],
            selectedIndex: _petIndex,
            onSelected: (i) => setState(() => _petIndex = i),
          ),
          Expanded(child: content),
        ],
      ),
    );
  }
}