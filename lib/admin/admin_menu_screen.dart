import 'package:flutter/material.dart';
import '../core/models/food_item.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';
import 'admin_edit_item_screen.dart';

class AdminMenuScreen extends StatefulWidget {
  const AdminMenuScreen({super.key});

  @override
  State<AdminMenuScreen> createState() => _AdminMenuScreenState();
}

class _AdminMenuScreenState extends State<AdminMenuScreen> {
  final _menuService = MenuService.instance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final menu = _menuService.menu;
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Menu')),
      body: menu.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant_menu_rounded, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text('No items yet', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Text('Tap + to add your first item', style: theme.textTheme.bodyMedium),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(kPaddingScreen),
              itemCount: menu.length,
              itemBuilder: (context, i) {
                final item = menu[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(kRadiusMedium),
                    child: InkWell(
                      onTap: () => _openEdit(context, item),
                      borderRadius: BorderRadius.circular(kRadiusMedium),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: kPaddingCard, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: theme.textTheme.titleMedium),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.category} · ${formatPhp(item.price)}',
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  Chip(
                                    label: Text(item.isAvailable ? 'Available' : 'Not available', style: const TextStyle(fontSize: 12)),
                                    backgroundColor: item.isAvailable ? Colors.green.shade50 : Colors.red.shade50,
                                    labelStyle: TextStyle(color: item.isAvailable ? Colors.green.shade800 : Colors.red.shade800, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_rounded),
                              onPressed: () => _openEdit(context, item),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.error),
                              onPressed: () => _remove(item),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openEdit(context, null),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Future<void> _openEdit(BuildContext context, FoodItem? item) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => AdminEditItemScreen(item: item)));
    setState(() {});
  }

  void _remove(FoodItem item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove item?'),
        content: Text('Remove "${item.name}" from the menu?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              _menuService.removeItem(item.id);
              Navigator.pop(ctx);
              setState(() {});
            },
            child: Text('Remove', style: TextStyle(color: Theme.of(context).colorScheme.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
