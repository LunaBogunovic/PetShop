import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../services/my_app_functions.dart';
import '../../widgets/empty_bag.dart';
import '../../widgets/orders/order_card.dart';

class OrdersScreen extends StatelessWidget {
  static const routeName = '/OrdersScreen';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final provider = context.watch<OrderProvider>();
    final orders = user == null ? [] : provider.ordersFor(user.id);

    if (orders.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Moje porudžbine')),
        body: const EmptyBagWidget(
          icon: Icons.receipt_long_outlined,
          title: 'Još nemate porudžbina',
          subtitle: 'Kad nešto poručite, pojaviće se ovde',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Moje porudžbine (${orders.length})')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: OrderCard(
                order: order,
                onCancel: () {
                  MyAppFunctions.showErrorOrWarningDialog(
                    context: context,
                    subtitle: 'Otkazati porudžbinu ${order.id}?',
                    isError: false,
                    fct: () => provider.cancel(order.id),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}