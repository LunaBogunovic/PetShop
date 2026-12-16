import 'package:flutter/material.dart';
import '../models/order_model.dart';
import 'cart_provider.dart';

class OrderProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> ordersFor(String userId) {
    return _orders.where((o) => o.userId == userId).toList().reversed.toList();
  }

  OrderModel placeOrder({
    required String userId,
    required List<CartItem> items,
    required double total,
    required String fullName,
    required String phone,
    required String address,
  }) {
    final order = OrderModel(
      id: 'NP-${1001 + _orders.length}',
      userId: userId,
      items: items
          .map(
            (c) => OrderItem(
              productId: c.product.id,
              name: c.product.name,
              price: c.product.price,
              quantity: c.quantity,
            ),
          )
          .toList(),
      total: total,
      status: OrderStatus.received,
      createdAt: DateTime.now(),
      fullName: fullName,
      phone: phone,
      address: address,
    );
    _orders.add(order);
    notifyListeners();
    return order;
  }

  void cancel(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1 || _orders[index].status != OrderStatus.received) return;
    _orders[index] = _orders[index].copyWith(status: OrderStatus.cancelled);
    notifyListeners();
  }
  // Sve porudžbine (za administratora)
  List<OrderModel> get allOrders => _orders.reversed.toList();

  void updateStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    _orders[index] = _orders[index].copyWith(status: newStatus);
    notifyListeners();
  }
}