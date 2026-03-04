import 'package:flutter/material.dart';
import '../core/models/food_item.dart';
import '../core/services/menu_service.dart';
import '../core/theme/app_theme.dart';

class SuperadminEditItemScreen extends StatefulWidget {
  const SuperadminEditItemScreen({super.key, this.item});

  final FoodItem? item;

  @override
  State<SuperadminEditItemScreen> createState() => _SuperadminEditItemScreenState();
}

class _SuperadminEditItemScreenState extends State<SuperadminEditItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();
  final _menuService = MenuService.instance;
  bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    if (item != null) {
      _nameController.text = item.name;
      _descController.text = item.description;
      _priceController.text = item.price.toString();
      _categoryController.text = item.category;
      _isAvailable = item.isAvailable;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.item == null;
    return Scaffold(
      appBar: AppBar(title: Text(isNew ? 'Superadmin — Add item' : 'Superadmin — Edit item')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(kPaddingScreen),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 2,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Required';
                if (double.tryParse(v) == null) return 'Invalid number';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _categoryController,
              decoration: const InputDecoration(labelText: 'Category'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Available'),
              subtitle: Text(_isAvailable ? 'Item is available' : 'Item is not available'),
              value: _isAvailable,
              onChanged: (v) => setState(() => _isAvailable = v),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _save,
              child: Text(isNew ? 'Add item' : 'Save changes'),
            ),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final description = _descController.text.trim();
    final price = double.parse(_priceController.text.trim());
    final category = _categoryController.text.trim();
    final item = widget.item;

    if (item == null) {
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      _menuService.addItem(FoodItem(
        id: id,
        name: name,
        description: description,
        price: price,
        category: category,
        isAvailable: _isAvailable,
      ));
    } else {
      _menuService.updateItem(item.id, item.copyWith(
        name: name,
        description: description,
        price: price,
        category: category,
        isAvailable: _isAvailable,
      ));
    }
    Navigator.pop(context);
  }
}
