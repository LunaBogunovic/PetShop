import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/icon_map.dart';
import '../../providers/cart_provider.dart';
import '../../providers/products_provider.dart';
import '../../screens/inner_screen/product_details.dart';
import '../../services/format.dart';
import '../product_image.dart';
import '../subtitle_text.dart';
import '../title_text.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final product = item.product;
    final iconName = context
            .read<ProductsProvider>()
            .findCategory(product.categorySlug)
            ?.iconName ??
        'category';

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        ),
        child: SizedBox(
          height: 128,
          child: Row(
            children: [
              SizedBox(
                width: 110,
                height: double.infinity,
                child: ProductImage(
                  imageUrl: product.imageUrl,
                  fallbackIcon: iconFromName(iconName),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 6, 4, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: TitlesTextWidget(
                                label: product.name,
                                fontSize: 14,
                                maxLines: 2,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            iconSize: 20,
                            icon: const Icon(Icons.close),
                            onPressed: () => cart.remove(product.id),
                          ),
                        ],
                      ),
                      SubtitleTextWidget(
                        label: product.priceText,
                        fontSize: 13,
                        color: AppColors.textMuted,
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            iconSize: 20,
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () =>
                                cart.setQuantity(product.id, item.quantity - 1),
                          ),
                          Text(
                            item.quantity.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            iconSize: 20,
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: item.quantity >= product.stock
                                ? null
                                : () => cart.setQuantity(
                                    product.id, item.quantity + 1),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: SubtitleTextWidget(
                              label: formatPrice(product.price * item.quantity),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.mintDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}