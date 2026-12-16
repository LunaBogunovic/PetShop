import 'package:flutter/material.dart';
import '../../consts/app_colors.dart';
import '../../models/order_model.dart';
import '../../services/format.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, this.onCancel});

  final OrderModel order;
  final VoidCallback? onCancel;

  Color get _statusColor => switch (order.status) {
        OrderStatus.received => Colors.blueGrey,
        OrderStatus.processing => Colors.orange,
        OrderStatus.shipped => Colors.blue,
        OrderStatus.delivered => Colors.green,
        OrderStatus.cancelled => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Porudžbina ${order.id}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status.label,
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              order.dateText,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
            const Divider(height: 24),
            for (final item in order.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.quantity} × ${item.name}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(formatPrice(item.price * item.quantity)),
                  ],
                ),
              ),
            const Divider(height: 24),
            Row(
              children: [
                const Text(
                  'Ukupno',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Text(
                  formatPrice(order.total),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.mintDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${order.fullName}, ${order.phone}\n${order.address}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
            if (onCancel != null && order.status == OrderStatus.received) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onCancel,
                  icon: const Icon(Icons.close),
                  label: const Text('Otkaži porudžbinu'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}