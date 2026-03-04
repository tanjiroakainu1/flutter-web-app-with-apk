import 'package:flutter/material.dart';
import 'auth/login_screen.dart';
import 'core/services/chat_service.dart';
import 'core/services/menu_service.dart';
import 'core/auth/auth_service.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MenuService.instance.loadFromStorage();
  await AuthService.instance.loadFromStorage();
  await ChatService.instance.loadFromStorage();
  runApp(const HermanansFoodOrderingApp());
}

class HermanansFoodOrderingApp extends StatelessWidget {
  const HermanansFoodOrderingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Food Ordering Hermana",
      theme: appTheme,
      home: const LoginScreen(),
    );
  }
}
