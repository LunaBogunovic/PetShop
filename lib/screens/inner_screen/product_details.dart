import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/icon_map.dart';
import '../../consts/pet_types.dart';
import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/products_provider.dart';
import '../../widgets/product_image.dart';
import '../../widgets/products/latest_arrival.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';
import '../../providers/viewed_recently_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
        context.read<ViewedProdProvider>().addViewedProd(productId: product.id);
    final products = context.watch<ProductsProvider>();
    final cart = context.watch<CartProvider>();
    final category = products.findCategory(product.categorySlug);
    final icon = iconFromName(category?.iconName ?? 'category');
    final similar = products
        .findByCategory(product.categorySlug)
        .where((p) => p.id != product.id)
        .take(6)
        .toList();

    final inStock = product.stock > 0;
    final qty = cart.items[product.id]?.quantity ?? 0;
    final canAdd = inStock && qty < product.stock;

    String buttonLabel;
    if (!inStock) {
      buttonLabel = 'Nema na stanju';
    } else if (qty >= product.stock) {
      buttonLabel = 'Maksimalna količina u korpi';
    } else if (qty == 0) {
      buttonLabel = 'Dodaj u korpu';
    } else {
      buttonLabel = 'Dodaj još (u korpi: $qty)';
    }

    return Scaffold(
      appBar: AppBar(title: Text(category?.name ?? 'Proizvod')),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.4,
                      child: SizedBox(
                        width: double.infinity,
                        child: ProductImage(
                          imageUrl: product.imageUrl,
                          fallbackIcon: icon,
                        ),
                      ),
                    ),
                    if (product.badge != null && product.badge!.isNotEmpty)
                      Positioned(
                        top: 12,
                        left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.peach,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            product.badge!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitlesTextWidget(label: product.name, fontSize: 22),
                      const SizedBox(height: 8),
                      SubtitleTextWidget(
                        label: product.priceText,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.mintDark,
                      ),
                      const SizedBox(height: 12),
                      SubtitleTextWidget(
                        label: product.subtitle,
                        fontSize: 15,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final type in product.petTypes)
                            Chip(
                              label: Text(petTypeLabels[type] ?? type),
                              backgroundColor: AppColors.mintLight,
                              side: BorderSide.none,
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            inStock ? Icons.check_circle : Icons.cancel,
                            size: 18,
                            color: inStock ? AppColors.mintDark : Colors.red,
                          ),
                          const SizedBox(width: 6),
                          SubtitleTextWidget(
                            label: inStock
                                ? 'Na stanju: ${product.stock} kom'
                                : 'Trenutno nema na stanju',
                            fontSize: 14,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: canAdd
                              ? () {
                                  context.read<CartProvider>().add(product);
                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(
                                      const SnackBar(
                                        content: Text('Dodato u korpu'),
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                }
                              : null,
                          icon: const Icon(Icons.shopping_bag_outlined),
                          label: Text(buttonLabel),
                        ),
                      ),
                      if (similar.isNotEmpty) ...[
                        const SizedBox(height: 28),
                        const TitlesTextWidget(label: 'Slični proizvodi'),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 110,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: similar.length,
                            itemBuilder: (context, index) {
                              final item = similar[index];
                              return LatestArrivalWidget(
                                product: item,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ProductDetailsScreen(product: item),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}