import 'food_item.dart';

/// Order status (kitchen/fulfillment).
enum OrderStatus { pending, preparing, ready, delivered, cancelled }

/// Payment method chosen by customer.
enum PaymentMethod { cash, gcash }

/// Payment status: pending or completed.
enum PaymentStatus { pending, completed }

/// Fulfillment type: pick up or deliver.
enum DeliveryType { pickUp, deliver }

/// Delivery/pick-up status: pending or completed.
enum DeliveryStatus { pending, completed }

/// Kitchen status (admin/superadmin only; not shown to customer).
enum KitchenStatus { pending, completed }

/// Calendar status (admin/superadmin only; not shown to customer).
enum CalendarStatus { pending, completed }

extension PaymentMethodX on PaymentMethod {
  String get displayName => this == PaymentMethod.gcash ? 'GCash' : 'Cash';
}

extension PaymentStatusX on PaymentStatus {
  String get displayName => name[0].toUpperCase() + name.substring(1);
}

extension DeliveryTypeX on DeliveryType {
  String get displayName => this == DeliveryType.pickUp ? 'Pick up' : 'Deliver';
}

extension DeliveryStatusX on DeliveryStatus {
  String get displayName => name[0].toUpperCase() + name.substring(1);
}

extension OrderStatusX on OrderStatus {
  String get displayName => name[0].toUpperCase() + name.substring(1);
}

extension KitchenStatusX on KitchenStatus {
  String get displayName => name[0].toUpperCase() + name.substring(1);
}

extension CalendarStatusX on CalendarStatus {
  String get displayName => name[0].toUpperCase() + name.substring(1);
}

/// Single line in an order (item + quantity).
class OrderItem {
  const OrderItem({required this.foodItem, this.quantity = 1});

  final FoodItem foodItem;
  final int quantity;

  double get subtotal => foodItem.price * quantity;

  Map<String, dynamic> toJson() => {
        'foodItem': foodItem.toJson(),
        'quantity': quantity,
      };

  static OrderItem fromJson(Map<String, dynamic> json) => OrderItem(
        foodItem: FoodItem.fromJson(Map<String, dynamic>.from(json['foodItem'] as Map)),
        quantity: json['quantity'] as int? ?? 1,
      );
}

/// Full order with payment and delivery info.
class Order {
  const Order({
    required this.id,
    required this.items,
    required this.customerName,
    required this.tableOrAddress,
    this.status = OrderStatus.pending,
    this.createdAt,
    this.customerEmail,
    this.paymentMethod = PaymentMethod.cash,
    this.paymentStatus = PaymentStatus.pending,
    this.deliveryType = DeliveryType.pickUp,
    this.deliveryStatus = DeliveryStatus.pending,
    this.kitchenStatus = KitchenStatus.pending,
    this.calendarStatus = CalendarStatus.pending,
    this.gcashNumber,
  });

  final String id;
  final List<OrderItem> items;
  final String customerName;
  final String tableOrAddress;
  final OrderStatus status;
  final DateTime? createdAt;
  final String? customerEmail;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final DeliveryType deliveryType;
  final DeliveryStatus deliveryStatus;
  final KitchenStatus kitchenStatus;
  final CalendarStatus calendarStatus;
  /// GCash mobile number when payment is GCash (e.g. 09533852423).
  final String? gcashNumber;

  double get total =>
      items.fold(0.0, (sum, item) => sum + item.foodItem.price * item.quantity);

  Order copyWith({
    String? id,
    List<OrderItem>? items,
    String? customerName,
    String? tableOrAddress,
    OrderStatus? status,
    DateTime? createdAt,
    String? customerEmail,
    PaymentMethod? paymentMethod,
    PaymentStatus? paymentStatus,
    DeliveryType? deliveryType,
    DeliveryStatus? deliveryStatus,
    KitchenStatus? kitchenStatus,
    CalendarStatus? calendarStatus,
    String? gcashNumber,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      customerName: customerName ?? this.customerName,
      tableOrAddress: tableOrAddress ?? this.tableOrAddress,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      customerEmail: customerEmail ?? this.customerEmail,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      deliveryType: deliveryType ?? this.deliveryType,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      kitchenStatus: kitchenStatus ?? this.kitchenStatus,
      calendarStatus: calendarStatus ?? this.calendarStatus,
      gcashNumber: gcashNumber ?? this.gcashNumber,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((e) => e.toJson()).toList(),
        'customerName': customerName,
        'tableOrAddress': tableOrAddress,
        'status': status.name,
        'createdAt': createdAt?.toIso8601String(),
        'customerEmail': customerEmail,
        'paymentMethod': paymentMethod.name,
        'paymentStatus': paymentStatus.name,
        'deliveryType': deliveryType.name,
        'deliveryStatus': deliveryStatus.name,
        'kitchenStatus': kitchenStatus.name,
        'calendarStatus': calendarStatus.name,
        'gcashNumber': gcashNumber,
      };

  static Order fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List<dynamic>? ?? [];
    return Order(
      id: json['id'] as String,
      items: itemsList.map((e) => OrderItem.fromJson(Map<String, dynamic>.from(e as Map))).toList(),
      customerName: json['customerName'] as String,
      tableOrAddress: json['tableOrAddress'] as String,
      status: OrderStatus.values.firstWhere((s) => s.name == json['status'], orElse: () => OrderStatus.pending),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'] as String) : null,
      customerEmail: json['customerEmail'] as String?,
      paymentMethod: PaymentMethod.values.firstWhere((e) => e.name == json['paymentMethod'], orElse: () => PaymentMethod.cash),
      paymentStatus: PaymentStatus.values.firstWhere((e) => e.name == json['paymentStatus'], orElse: () => PaymentStatus.pending),
      deliveryType: DeliveryType.values.firstWhere((e) => e.name == json['deliveryType'], orElse: () => DeliveryType.pickUp),
      deliveryStatus: DeliveryStatus.values.firstWhere((e) => e.name == json['deliveryStatus'], orElse: () => DeliveryStatus.pending),
      kitchenStatus: KitchenStatus.values.firstWhere((e) => e.name == json['kitchenStatus'], orElse: () => KitchenStatus.pending),
      calendarStatus: CalendarStatus.values.firstWhere((e) => e.name == json['calendarStatus'], orElse: () => CalendarStatus.pending),
      gcashNumber: json['gcashNumber'] as String?,
    );
  }
}
