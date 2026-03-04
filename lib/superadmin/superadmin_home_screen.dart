import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../core/theme/app_theme.dart';
import 'superadmin_chat_screen.dart';
import 'superadmin_menu_screen.dart';
import 'superadmin_orders_screen.dart';

class SuperadminHomeScreen extends StatelessWidget {
  const SuperadminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Superadmin'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (r) => false,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(kPaddingScreen),
        children: [
          const SizedBox(height: 8),
          Text('Food Ordering Hermana', style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          _NavCard(
            title: 'Manage Menu',
            subtitle: 'Add, edit, or remove menu items',
            icon: Icons.restaurant_menu_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SuperadminMenuScreen())),
          ),
          const SizedBox(height: 14),
          _NavCard(
            title: 'View Orders',
            subtitle: 'See and update order status',
            icon: Icons.receipt_long_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SuperadminOrdersScreen())),
          ),
          const SizedBox(height: 14),
          _NavCard(
            title: 'Chat',
            subtitle: 'Chat with admin',
            icon: Icons.chat_bubble_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SuperadminChatScreen())),
          ),
        ],
      ),
    );
  }
}

class _NavCard extends StatelessWidget {
  const _NavCard({required this.title, required this.subtitle, required this.icon, required this.onTap});

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(kRadiusMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(kRadiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(kPaddingCard),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(kRadiusSmall),
                ),
                child: Icon(icon, size: 28, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
