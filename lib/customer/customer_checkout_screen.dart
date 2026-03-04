import 'package:flutter/material.dart';
import '../core/auth/auth_service.dart';
import '../core/models/order.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';

class CustomerCheckoutScreen extends StatefulWidget {
  const CustomerCheckoutScreen({super.key, required this.items, required this.total, required this.onOrderPlaced});

  final List<OrderItem> items;
  final double total;
  final VoidCallback onOrderPlaced;

  @override
  State<CustomerCheckoutScreen> createState() => _CustomerCheckoutScreenState();
}

/// Philippine GCash/mobile format: 09 followed by 9 digits (11 chars).
bool _isValidGcashNumber(String? s) {
  if (s == null || s.isEmpty) return false;
  final digits = s.replaceAll(RegExp(r'\s'), '');
  return RegExp(r'^09\d{9}$').hasMatch(digits);
}

class _CustomerCheckoutScreenState extends State<CustomerCheckoutScreen> {
  final _nameController = TextEditingController();
  final _tableController = TextEditingController();
  final _gcashController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _auth = AuthService.instance;
  PaymentMethod _paymentMethod = PaymentMethod.cash;
  DeliveryType _deliveryType = DeliveryType.pickUp;

  @override
  void initState() {
    super.initState();
    final email = _auth.currentCustomerEmail;
    if (email != null) {
      final customer = _auth.getCustomerByEmail(email);
      if (customer != null) _nameController.text = customer.name;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _tableController.dispose();
    _gcashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(kPaddingScreen),
          children: [
            Container(
              padding: const EdgeInsets.all(kPaddingCard),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(kRadiusMedium),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Order total', style: theme.textTheme.titleMedium),
                  Text(formatPhp(widget.total), style: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.primary)),
                ],
              ),
            ),
            const SizedBox(height: 28),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Your name', prefixIcon: Icon(Icons.person_outline_rounded, size: 22)),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tableController,
              decoration: const InputDecoration(
                labelText: 'Table number or delivery address',
                prefixIcon: Icon(Icons.place_outlined, size: 22),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            Text('Payment method', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            SegmentedButton<PaymentMethod>(
              segments: const [
                ButtonSegment(value: PaymentMethod.cash, label: Text('Cash'), icon: Icon(Icons.payments_outlined)),
                ButtonSegment(value: PaymentMethod.gcash, label: Text('GCash'), icon: Icon(Icons.phone_android_outlined)),
              ],
              selected: {_paymentMethod},
              onSelectionChanged: (s) => setState(() => _paymentMethod = s.first),
            ),
            if (_paymentMethod == PaymentMethod.gcash) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(kPaddingCard),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(kRadiusMedium),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.phone_android_outlined, size: 20, color: theme.colorScheme.primary),
                        const SizedBox(width: 8),
                        Text('GCash number', style: theme.textTheme.titleSmall),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _gcashController,
                      decoration: const InputDecoration(
                        hintText: 'e.g. 09533852423',
                        prefixIcon: Icon(Icons.smartphone_outlined, size: 22),
                      ),
                      keyboardType: TextInputType.phone,
                      maxLength: 11,
                      validator: (v) {
                        if (_paymentMethod != PaymentMethod.gcash) return null;
                        if (v == null || v.trim().isEmpty) return 'Enter your GCash number';
                        if (!_isValidGcashNumber(v.trim())) return 'Use 09 followed by 9 digits (e.g. 09533852423)';
                        return null;
                      },
                      onChanged: (_) => setState(() {}),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Text('Pick up or Deliver', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            SegmentedButton<DeliveryType>(
              segments: const [
                ButtonSegment(value: DeliveryType.pickUp, label: Text('Pick up'), icon: Icon(Icons.storefront_outlined)),
                ButtonSegment(value: DeliveryType.deliver, label: Text('Deliver'), icon: Icon(Icons.delivery_dining_outlined)),
              ],
              selected: {_deliveryType},
              onSelectionChanged: (s) => setState(() => _deliveryType = s.first),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _placeOrder,
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 18)),
              child: const Text('Place order'),
            ),
          ],
        ),
      ),
    );
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;
    final gcashNumber = _paymentMethod == PaymentMethod.gcash
        ? _gcashController.text.trim().replaceAll(RegExp(r'\s'), '')
        : null;
    final order = MenuService.instance.placeOrder(
      items: widget.items,
      customerName: _nameController.text.trim(),
      tableOrAddress: _tableController.text.trim(),
      customerEmail: _auth.currentCustomerEmail,
      paymentMethod: _paymentMethod,
      deliveryType: _deliveryType,
      gcashNumber: gcashNumber,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order ${order.id} placed!'), behavior: SnackBarBehavior.floating),
    );
    widget.onOrderPlaced();
  }
}
