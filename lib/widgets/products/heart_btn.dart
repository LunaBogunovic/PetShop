import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../services/my_app_functions.dart';

class HeartButtonWidget extends StatelessWidget {
  const HeartButtonWidget({
    super.key,
    required this.productId,
    this.size = 20,
    this.bkgColor = Colors.transparent,
  });

  final String productId;
  final double size;
  final Color bkgColor;

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final isIn = wishlist.isProdinWishlist(productId: productId);

    return Container(
      decoration: BoxDecoration(color: bkgColor, shape: BoxShape.circle),
      child: IconButton(
        visualDensity: VisualDensity.compact,
        onPressed: () {
          if (!context.read<UserProvider>().isLoggedIn) {
            MyAppFunctions.showErrorOrWarningDialog(
              context: context,
              subtitle: 'Prvo se prijavite da biste dodali proizvod u omiljene',
              fct: () {},
            );
            return;
          }
          wishlist.addOrRemoveFromWishlist(productId: productId);
        },
        icon: Icon(
          isIn ? Icons.favorite : Icons.favorite_border_outlined,
          size: size,
          color: isIn ? AppColors.peach : AppColors.mintDark,
        ),
      ),
    );
  }
}