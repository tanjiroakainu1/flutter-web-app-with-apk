import 'package:flutter/material.dart';
import '../core/models/order.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';

/// Kitchen orders view. Shows orders and kitchen status (staff-only). MVC: View.
class KitchenOrdersScreen extends StatefulWidget {
  const KitchenOrdersScreen({super.key});

  @override
  State<KitchenOrdersScreen> createState() => _KitchenOrdersScreenState();
}

class _KitchenOrdersScreenState extends State<KitchenOrdersScreen> {
  final _menuService = MenuService.instance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final orders = _menuService.orders;
    if (orders.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kitchen Orders')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.receipt_long_rounded, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text(
                'No orders yet',
                style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Kitchen Orders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(kPaddingScreen),
        itemCount: orders.length,
        itemBuilder: (context, i) {
          final order = orders[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(kRadiusMedium),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: kPaddingCard, vertical: 8),
                childrenPadding: const EdgeInsets.fromLTRB(kPaddingCard, 0, kPaddingCard, 16),
                title: Text(order.id, style: theme.textTheme.titleMedium),
                subtitle: Text(
                  '${order.customerName} · ${order.tableOrAddress} · ${formatPhp(order.total)}',
                  style: theme.textTheme.bodyMedium,
                ),
                children: [
                  ...order.items.map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '${e.quantity}x ${e.foodItem.name} — ${formatPhp(e.subtotal)}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      )),
                  const SizedBox(height: 12),
                  Text('Kitchen: ${order.kitchenStatus.displayName}', style: theme.textTheme.labelLarge),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: KitchenStatus.values
                        .where((s) => s != order.kitchenStatus)
                        .map((status) => FilterChip(
                              label: Text('Kitchen ${status.displayName}'),
                              selected: false,
                              onSelected: (_) {
                                _menuService.updateOrderKitchenStatus(order.id, status);
                                setState(() {});
                              },
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  Text('Order: ${order.status.displayName}', style: theme.textTheme.labelLarge),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: OrderStatus.values
                        .where((s) => s != order.status)
                        .map((status) => FilterChip(
                              label: Text(status.displayName),
                              selected: false,
                              onSelected: (_) {
                                _menuService.updateOrderStatus(order.id, status);
                                setState(() {});
                              },
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
