enum OrderStatus { received, processing, shipped, delivered, cancelled }

extension OrderStatusLabel on OrderStatus {
  String get label => switch (this) {
        OrderStatus.received => 'Primljena',
        OrderStatus.processing => 'U obradi',
        OrderStatus.shipped => 'Poslata',
        OrderStatus.delivered => 'Isporučena',
        OrderStatus.cancelled => 'Otkazana',
      };
}

class OrderItem {
  final String productId;
  final String name;
  final double price;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
  });
}

class OrderModel {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double total;
  final OrderStatus status;
  final DateTime createdAt;
  final String fullName;
  final String phone;
  final String address;

  const OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.fullName,
    required this.phone,
    required this.address,
  });

  String get dateText {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(createdAt.day)}.${two(createdAt.month)}.${createdAt.year}. '
        '${two(createdAt.hour)}:${two(createdAt.minute)}';
  }

  OrderModel copyWith({OrderStatus? status}) {
    return OrderModel(
      id: id,
      userId: userId,
      items: items,
      total: total,
      status: status ?? this.status,
      createdAt: createdAt,
      fullName: fullName,
      phone: phone,
      address: address,
    );
  }
}