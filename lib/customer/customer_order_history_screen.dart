import 'package:flutter/material.dart';
import '../core/auth/auth_service.dart';
import '../core/models/order.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';

class CustomerOrderHistoryScreen extends StatefulWidget {
  const CustomerOrderHistoryScreen({super.key});

  @override
  State<CustomerOrderHistoryScreen> createState() => _CustomerOrderHistoryScreenState();
}

class _CustomerOrderHistoryScreenState extends State<CustomerOrderHistoryScreen> {
  final _auth = AuthService.instance;
  final _menuService = MenuService.instance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final email = _auth.currentCustomerEmail;
    if (email == null || email.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order History')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off_rounded, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text('Not logged in as customer.', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
            ],
          ),
        ),
      );
    }
    final orders = _menuService.getOrdersForCustomer(email);
    if (orders.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order History')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.receipt_long_rounded, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text('No orders yet.', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
              const SizedBox(height: 8),
              Text('Place an order from the menu.', style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(kPaddingScreen),
        itemCount: orders.length,
        itemBuilder: (context, i) {
          final order = orders[i];
          final dateStr = order.createdAt != null
              ? '${order.createdAt!.year}-${order.createdAt!.month.toString().padLeft(2, '0')}-${order.createdAt!.day.toString().padLeft(2, '0')}'
              : '—';
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(kRadiusMedium),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: kPaddingCard, vertical: 10),
                childrenPadding: const EdgeInsets.fromLTRB(kPaddingCard, 0, kPaddingCard, 16),
                title: Text(order.id, style: theme.textTheme.titleMedium),
                subtitle: Text('$dateStr · ${formatPhp(order.total)} · ${order.status.displayName}', style: theme.textTheme.bodyMedium),
                children: [
                  Text(order.tableOrAddress, style: theme.textTheme.labelLarge),
                  const SizedBox(height: 10),
                  ...order.items.map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text('${e.quantity}x ${e.foodItem.name} — ${formatPhp(e.subtotal)}', style: theme.textTheme.bodyMedium),
                      )),
                  const SizedBox(height: 10),
                  Text('Order: ${order.status.displayName}', style: theme.textTheme.bodyMedium),
                  Text('Payment: ${order.paymentMethod.displayName} · ${order.paymentStatus.displayName}${order.paymentMethod == PaymentMethod.gcash && order.gcashNumber != null ? ' · ${order.gcashNumber}' : ''}', style: theme.textTheme.bodyMedium),
                  Text('Fulfillment: ${order.deliveryType.displayName} · ${order.deliveryStatus.displayName}', style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
