import 'package:flutter/material.dart';
import '../consts/app_colors.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.imageUrl,
    required this.fallbackIcon,
    this.fit = BoxFit.cover,
  });

  final String imageUrl;
  final IconData fallbackIcon;
  final BoxFit fit;

  Widget _fallback() {
    return Container(
      color: AppColors.mintLight,
      child: Center(
        child: Icon(fallbackIcon, size: 34, color: AppColors.mintDark),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) return _fallback();
    return Image.network(
      imageUrl,
      fit: fit,
      errorBuilder: (_, __, ___) => _fallback(),
    );
  }
}