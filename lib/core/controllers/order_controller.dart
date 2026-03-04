import '../models/order.dart';
import '../services/menu_service.dart';

/// MVC: Controller for order operations. Delegates to [MenuService].
class OrderController {
  OrderController._();
  static final OrderController instance = OrderController._();

  final MenuService _menu = MenuService.instance;

  List<Order> get orders => _menu.orders;

  void updateOrderStatus(String orderId, OrderStatus status) {
    _menu.updateOrderStatus(orderId, status);
  }

  void updateOrderPaymentStatus(String orderId, PaymentStatus status) {
    _menu.updateOrderPaymentStatus(orderId, status);
  }

  void updateOrderDeliveryStatus(String orderId, DeliveryStatus status) {
    _menu.updateOrderDeliveryStatus(orderId, status);
  }

  void updateOrderKitchenStatus(String orderId, KitchenStatus status) {
    _menu.updateOrderKitchenStatus(orderId, status);
  }

  void updateOrderCalendarStatus(String orderId, CalendarStatus status) {
    _menu.updateOrderCalendarStatus(orderId, status);
  }
}
