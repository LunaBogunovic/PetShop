import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../providers/cart_provider.dart';
import '../../services/format.dart';
import '../../widgets/cart/cart_item_widget.dart';
import '../../widgets/empty_bag.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';
import '../../providers/user_provider.dart';
import '../../widgets/cart/checkout_sheet.dart';
import '../auth/login.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/CartScreen';
  const CartScreen({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Isprazni korpu'),
        content: const Text('Da li želite da uklonite sve proizvode iz korpe?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Ne'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Da'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<CartProvider>().clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.itemList;

    if (items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Korpa')),
        body: const EmptyBagWidget(
          icon: Icons.shopping_bag_outlined,
          title: 'Korpa je prazna',
          subtitle: 'Dodajte proizvode da biste ih videli ovde',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Korpa (${cart.totalQuantity})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmClear(context),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return CartItemWidget(item: items[index]);
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: const Border(top: BorderSide(color: AppColors.mintLight)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SubtitleTextWidget(
                        label: 'Ukupno',
                        fontSize: 13,
                        color: AppColors.textMuted,
                      ),
                      TitlesTextWidget(
                        label: formatPrice(cart.total),
                        fontSize: 20,
                        color: AppColors.mintDark,
                      ),
                    ],
                  ),
                ),
                               ElevatedButton(
                  onPressed: () {
                    if (!context.read<UserProvider>().isLoggedIn) {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: const Text(
                              'Za porudžbinu je potrebna prijava',
                            ),
                            action: SnackBarAction(
                              label: 'Prijavi se',
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              ),
                            ),
                          ),
                        );
                      return;
                    }
                    CheckoutSheet.show(context);
                  },
                  child: const Text('Poruči'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}