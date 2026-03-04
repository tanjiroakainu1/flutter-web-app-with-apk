import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../core/models/food_item.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';
import 'customer_cart_screen.dart';
import 'customer_order_history_screen.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final _menuService = MenuService.instance;
  final List<OrderLine> _cart = [];

  void _addToCart(FoodItem item) {
    final i = _cart.indexWhere((e) => e.item.id == item.id);
    if (i >= 0) {
      _cart[i] = OrderLine(item: item, quantity: _cart[i].quantity + 1);
    } else {
      _cart.add(OrderLine(item: item, quantity: 1));
    }
    setState(() {});
  }

  int _cartCount() => _cart.fold(0, (n, e) => n + e.quantity);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final menu = _menuService.availableMenu;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: 'Order history',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerOrderHistoryScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (r) => false),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_rounded),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CustomerCartScreen(
                      cart: List.from(_cart),
                      onCartUpdated: (updated) {
                        _cart.clear();
                        _cart.addAll(updated);
                        setState(() {});
                      },
                    ),
                  ),
                ),
              ),
              if (_cartCount() > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Color(0xFFE65100), shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                    child: Text('${_cartCount()}', style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: menu.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant_rounded, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text('No items available', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Text('Check back later for the menu.', style: theme.textTheme.bodyMedium),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(kPaddingScreen),
              itemCount: menu.length,
              itemBuilder: (context, i) {
                final item = menu[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(kRadiusMedium),
                    child: InkWell(
                      onTap: () => _addToCart(item),
                      borderRadius: BorderRadius.circular(kRadiusMedium),
                      child: Padding(
                        padding: const EdgeInsets.all(kPaddingCard),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: theme.textTheme.titleMedium),
                                  const SizedBox(height: 6),
                                  Text(item.description, style: theme.textTheme.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 10),
                                  Text(formatPhp(item.price), style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.primary)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            FilledButton.tonalIcon(
                              onPressed: () => _addToCart(item),
                              icon: const Icon(Icons.add_rounded, size: 20),
                              label: const Text('Add'),
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusSmall)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class OrderLine {
  OrderLine({required this.item, this.quantity = 1});
  final FoodItem item;
  int quantity;
}
