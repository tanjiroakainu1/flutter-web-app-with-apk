import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/food_item.dart';
import '../models/order.dart';

/// Menu and orders with local storage (SharedPreferences) persistence.
class MenuService {
  MenuService._();
  static final MenuService instance = MenuService._();

  static const String _keyMenu = 'food_ordering_hermana_menu';
  static const String _keyOrders = 'food_ordering_hermana_orders';
  static const String _keyOrderIdCounter = 'food_ordering_hermana_order_id_counter';

  final List<FoodItem> _menu = [];
  final List<Order> _orders = [];
  int _orderIdCounter = 1;

  List<FoodItem> get menu => List.unmodifiable(_menu);

  List<FoodItem> get availableMenu =>
      List.unmodifiable(_menu.where((e) => e.isAvailable));

  List<Order> get orders => List.unmodifiable(_orders);

  /// Load menu, orders, and counter from local storage. Call from main() before runApp.
  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final menuJson = prefs.getString(_keyMenu);
    if (menuJson != null) {
      try {
        final list = jsonDecode(menuJson) as List<dynamic>;
        _menu.clear();
        for (final e in list) {
          _menu.add(FoodItem.fromJson(Map<String, dynamic>.from(e as Map)));
        }
      } catch (_) {}
    }
    if (_menu.isEmpty) {
      _menu.addAll(_defaultMenu);
    }
    final ordersJson = prefs.getString(_keyOrders);
    if (ordersJson != null) {
      try {
        final list = jsonDecode(ordersJson) as List<dynamic>;
        _orders.clear();
        for (final e in list) {
          _orders.add(Order.fromJson(Map<String, dynamic>.from(e as Map)));
        }
      } catch (_) {}
    }
    _orderIdCounter = prefs.getInt(_keyOrderIdCounter) ?? 1;
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyMenu, jsonEncode(_menu.map((e) => e.toJson()).toList()));
    await prefs.setString(_keyOrders, jsonEncode(_orders.map((e) => e.toJson()).toList()));
    await prefs.setInt(_keyOrderIdCounter, _orderIdCounter);
  }

  List<FoodItem> get _defaultMenu => [
        const FoodItem(
          id: '1',
          name: 'Margherita Pizza',
          description: 'Tomato, mozzarella, basil',
          price: 12.99,
          category: 'Pizza',
          isAvailable: true,
        ),
        const FoodItem(
          id: '2',
          name: 'Caesar Salad',
          description: 'Romaine, parmesan, croutons',
          price: 8.99,
          category: 'Salads',
          isAvailable: true,
        ),
        const FoodItem(
          id: '3',
          name: 'Burger & Fries',
          description: 'Beef patty, lettuce, tomato, fries',
          price: 14.99,
          category: 'Mains',
          isAvailable: true,
        ),
      ];

  void addItem(FoodItem item) {
    _menu.add(item);
    _saveToStorage();
  }

  void updateItem(String id, FoodItem updated) {
    final i = _menu.indexWhere((e) => e.id == id);
    if (i >= 0) {
      _menu[i] = updated;
      _saveToStorage();
    }
  }

  void removeItem(String id) {
    _menu.removeWhere((e) => e.id == id);
    _saveToStorage();
  }

  FoodItem? getItemById(String id) {
    try {
      return _menu.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  Order placeOrder({
    required List<OrderItem> items,
    required String customerName,
    required String tableOrAddress,
    String? customerEmail,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    DeliveryType deliveryType = DeliveryType.pickUp,
    String? gcashNumber,
  }) {
    final order = Order(
      id: 'ORD-$_orderIdCounter',
      items: items,
      customerName: customerName,
      tableOrAddress: tableOrAddress,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      customerEmail: customerEmail,
      paymentMethod: paymentMethod,
      paymentStatus: PaymentStatus.pending,
      deliveryType: deliveryType,
      deliveryStatus: DeliveryStatus.pending,
      kitchenStatus: KitchenStatus.pending,
      calendarStatus: CalendarStatus.pending,
      gcashNumber: gcashNumber,
    );
    _orderIdCounter++;
    _orders.add(order);
    _saveToStorage();
    return order;
  }

  List<Order> getOrdersForCustomer(String email) {
    final e = email.trim().toLowerCase();
    final list = _orders.where((o) => o.customerEmail?.toLowerCase() == e).toList();
    list.sort((a, b) {
      final at = a.createdAt ?? DateTime(0);
      final bt = b.createdAt ?? DateTime(0);
      return bt.compareTo(at);
    });
    return list;
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final i = _orders.indexWhere((e) => e.id == orderId);
    if (i >= 0) {
      _orders[i] = _orders[i].copyWith(status: status);
      _saveToStorage();
    }
  }

  void updateOrderPaymentStatus(String orderId, PaymentStatus status) {
    final i = _orders.indexWhere((e) => e.id == orderId);
    if (i >= 0) {
      _orders[i] = _orders[i].copyWith(paymentStatus: status);
      _saveToStorage();
    }
  }

  void updateOrderDeliveryStatus(String orderId, DeliveryStatus status) {
    final i = _orders.indexWhere((e) => e.id == orderId);
    if (i >= 0) {
      _orders[i] = _orders[i].copyWith(deliveryStatus: status);
      _saveToStorage();
    }
  }

  void updateOrderKitchenStatus(String orderId, KitchenStatus status) {
    final i = _orders.indexWhere((e) => e.id == orderId);
    if (i >= 0) {
      _orders[i] = _orders[i].copyWith(kitchenStatus: status);
      _saveToStorage();
    }
  }

  void updateOrderCalendarStatus(String orderId, CalendarStatus status) {
    final i = _orders.indexWhere((e) => e.id == orderId);
    if (i >= 0) {
      _orders[i] = _orders[i].copyWith(calendarStatus: status);
      _saveToStorage();
    }
  }

  Order? getOrderById(String id) {
    try {
      return _orders.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}
