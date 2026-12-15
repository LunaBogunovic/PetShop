import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../providers/products_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../services/my_app_functions.dart';
import '../../widgets/empty_bag.dart';
import '../../widgets/products/product_widget.dart';
import '../../widgets/title_text.dart';

class WishlistScreen extends StatelessWidget {
  static const routeName = '/WishlistScreen';
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final productsProvider = context.watch<ProductsProvider>();

    final products = wishlist.getWishlists.keys
        .map((id) => productsProvider.findById(id))
        .whereType<ProductModel>()
        .toList();

    if (products.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Omiljeni')),
        body: const EmptyBagWidget(
          icon: Icons.favorite_border,
          title: 'Lista omiljenih je prazna',
          subtitle: 'Dodajte proizvode klikom na srce',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: TitlesTextWidget(label: 'Omiljeni (${products.length})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever_rounded),
            onPressed: () {
              MyAppFunctions.showErrorOrWarningDialog(
                context: context,
                subtitle: 'Obrisati listu omiljenih?',
                isError: false,
                fct: () => wishlist.clearLocalWishlist(),
              );
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 260,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductWidget(product: products[index]);
        },
      ),
    );
  }
}