import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../providers/products_provider.dart';
import '../../providers/viewed_recently_provider.dart';
import '../../services/my_app_functions.dart';
import '../../widgets/empty_bag.dart';
import '../../widgets/products/product_widget.dart';
import '../../widgets/title_text.dart';

class ViewedRecentlyScreen extends StatelessWidget {
  static const routeName = '/ViewedRecentlyScreen';
  const ViewedRecentlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewed = context.watch<ViewedProdProvider>();
    final productsProvider = context.watch<ProductsProvider>();

    final products = viewed.latestFirst
        .map((v) => productsProvider.findById(v.productId))
        .whereType<ProductModel>()
        .toList();

    if (products.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Nedavno pregledano')),
        body: const EmptyBagWidget(
          icon: Icons.history,
          title: 'Još nema pregledanih proizvoda',
          subtitle: 'Otvorite neki proizvod i pojaviće se ovde',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: TitlesTextWidget(label: 'Nedavno pregledano (${products.length})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever_rounded),
            onPressed: () {
              MyAppFunctions.showErrorOrWarningDialog(
                context: context,
                subtitle: 'Obrisati listu pregledanih?',
                isError: false,
                fct: () => viewed.clearViewed(),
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