import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/icon_map.dart';
import '../../models/product_model.dart';
import '../../providers/products_provider.dart';
import '../product_image.dart';
import '../subtitle_text.dart';
import '../title_text.dart';

class LatestArrivalWidget extends StatelessWidget {
  const LatestArrivalWidget({super.key, required this.product, this.onTap});

  final ProductModel product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final iconName = context
            .read<ProductsProvider>()
            .findCategory(product.categorySlug)
            ?.iconName ??
        'category';

    return SizedBox(
      width: 270,
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(right: 12),
        child: InkWell(
          onTap: onTap,
          child: Row(
            children: [
              SizedBox(
                width: 100,
                height: double.infinity,
                child: ProductImage(
                  imageUrl: product.imageUrl,
                  fallbackIcon: iconFromName(iconName),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitlesTextWidget(
                        label: product.name,
                        fontSize: 14,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 6),
                      SubtitleTextWidget(
                        label: product.priceText,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.mintDark,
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