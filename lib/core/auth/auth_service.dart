import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Auth for Food Ordering Hermana. Customers persisted in local storage.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  static const String _keyCustomers = 'food_ordering_hermana_customers';

  static const String superadminEmail = 'superadmin@gmail.com';
  static const String superadminPassword = 'superadmin123';
  static const String adminEmail = 'admin@gmail.com';
  static const String adminPassword = 'admin123';
  static const String kitchenEmail = 'kitchen@gmail.com';
  static const String kitchenPassword = 'kitchen123';
  static const String deliveryGuyEmail = 'deliveryguy@gmail.com';
  static const String deliveryGuyPassword = 'deliveryguy123';

  final List<CustomerAccount> _customers = [];
  String? _currentCustomerEmail;

  String? get currentCustomerEmail => _currentCustomerEmail;

  void setCurrentCustomer(String? email) {
    _currentCustomerEmail = email?.trim().toLowerCase();
  }

  void clearCurrentCustomer() {
    _currentCustomerEmail = null;
  }

  /// Load customers from local storage. Call from main() before runApp.
  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyCustomers);
    if (jsonStr != null) {
      try {
        final list = jsonDecode(jsonStr) as List<dynamic>;
        _customers.clear();
        for (final e in list) {
          _customers.add(CustomerAccount.fromJson(Map<String, dynamic>.from(e as Map)));
        }
      } catch (_) {}
    }
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _keyCustomers,
      jsonEncode(_customers.map((e) => e.toJson()).toList()),
    );
  }

  LoginRole? login(String email, String password) {
    final e = email.trim().toLowerCase();
    if (e == superadminEmail && password == superadminPassword) return LoginRole.superadmin;
    if (e == adminEmail && password == adminPassword) return LoginRole.admin;
    if (e == kitchenEmail && password == kitchenPassword) return LoginRole.kitchen;
    if (e == deliveryGuyEmail && password == deliveryGuyPassword) return LoginRole.deliveryGuy;
    if (_customers.any((c) => c.email.toLowerCase() == e && c.password == password)) {
      setCurrentCustomer(e);
      return LoginRole.customer;
    }
    return null;
  }

  bool loginAdmin(String email, String password) =>
      login(email, password) == LoginRole.admin;

  bool loginCustomer(String email, String password) =>
      login(email, password) == LoginRole.customer;

  CustomerAccount? getCustomerByEmail(String email) {
    final e = email.trim().toLowerCase();
    try {
      return _customers.firstWhere((c) => c.email.toLowerCase() == e);
    } catch (_) {
      return null;
    }
  }

  bool registerCustomer(String name, String email, String password) {
    final e = email.trim().toLowerCase();
    if (e == superadminEmail || e == adminEmail || e == kitchenEmail || e == deliveryGuyEmail || _customers.any((c) => c.email.toLowerCase() == e)) {
      return false;
    }
    _customers.add(CustomerAccount(name: name.trim(), email: e, password: password));
    _saveToStorage();
    return true;
  }
}

enum LoginRole { superadmin, admin, kitchen, deliveryGuy, customer }

class CustomerAccount {
  CustomerAccount({
    required this.name,
    required this.email,
    required this.password,
  });
  final String name;
  final String email;
  final String password;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'password': password,
      };

  static CustomerAccount fromJson(Map<String, dynamic> json) => CustomerAccount(
        name: json['name'] as String,
        email: json['email'] as String,
        password: json['password'] as String,
      );
}
