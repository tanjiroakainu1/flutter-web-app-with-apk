import 'package:flutter/material.dart';
import '../core/models/order.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';
import 'customer_checkout_screen.dart';
import 'customer_home_screen.dart';

class CustomerCartScreen extends StatefulWidget {
  const CustomerCartScreen({super.key, required this.cart, required this.onCartUpdated});

  final List<OrderLine> cart;
  final void Function(List<OrderLine>) onCartUpdated;

  @override
  State<CustomerCartScreen> createState() => _CustomerCartScreenState();
}

class _CustomerCartScreenState extends State<CustomerCartScreen> {
  late List<OrderLine> _cart;

  @override
  void initState() {
    super.initState();
    _cart = List.from(widget.cart);
  }

  void _updateCart() => widget.onCartUpdated(_cart);

  void _changeQty(OrderLine line, int delta) {
    final i = _cart.indexWhere((e) => e.item.id == line.item.id);
    if (i < 0) return;
    final q = _cart[i].quantity + delta;
    if (q <= 0) {
      _cart.removeAt(i);
    } else {
      _cart[i] = OrderLine(item: line.item, quantity: q);
    }
    setState(_updateCart);
  }

  void _remove(OrderLine line) {
    _cart.removeWhere((e) => e.item.id == line.item.id);
    setState(_updateCart);
  }

  double get _total => _cart.fold(0.0, (s, e) => s + e.item.price * e.quantity);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_cart.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Cart')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_rounded, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text('Cart is empty', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
              const SizedBox(height: 8),
              Text('Add items from the menu.', style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(kPaddingScreen),
              itemCount: _cart.length,
              itemBuilder: (context, i) {
                final line = _cart[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(kRadiusMedium),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: kPaddingCard, vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(line.item.name, style: theme.textTheme.titleMedium),
                                Text('${formatPhp(line.item.price)} × ${line.quantity}', style: theme.textTheme.bodyMedium),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton.filledTonal(
                                icon: const Icon(Icons.remove_rounded, size: 20),
                                onPressed: () => _changeQty(line, -1),
                                style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                              ),
                              Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('${line.quantity}', style: theme.textTheme.titleMedium)),
                              IconButton.filledTonal(
                                icon: const Icon(Icons.add_rounded, size: 20),
                                onPressed: () => _changeQty(line, 1),
                                style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.error, size: 22),
                                onPressed: () => _remove(line),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(kPaddingScreen),
            decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, -2))]),
            child: SafeArea(
              child: Row(
                children: [
                  Text('Total: ${formatPhp(_total)}', style: theme.textTheme.titleLarge),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CustomerCheckoutScreen(
                          items: _cart.map((e) => OrderItem(foodItem: e.item, quantity: e.quantity)).toList(),
                          total: _total,
                          onOrderPlaced: () {
                            _cart.clear();
                            _updateCart();
                            Navigator.popUntil(context, (r) => r.isFirst);
                          },
                        ),
                      ),
                    ),
                    child: const Text('Checkout'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
