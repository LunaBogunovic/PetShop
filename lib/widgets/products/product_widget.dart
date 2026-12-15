import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/icon_map.dart';
import '../../models/product_model.dart';
import '../../providers/products_provider.dart';
import '../../screens/inner_screen/product_details.dart';
import '../product_card.dart';
import 'heart_btn.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final iconName = context
            .read<ProductsProvider>()
            .findCategory(product.categorySlug)
            ?.iconName ??
        'category';

    return Stack(
      children: [
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailsScreen(product: product),
            ),
          ),
          child: ProductCard(
            title: product.name,
            subtitle: product.subtitle,
            price: product.priceText,
            badgeText: product.badge,
            imageUrl: product.imageUrl,
            fallbackIcon: iconFromName(iconName),
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: HeartButtonWidget(
            productId: product.id,
            bkgColor: Colors.white70,
          ),
        ),
      ],
    );
  }
}