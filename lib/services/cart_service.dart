import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService extends ChangeNotifier {
  CartService._();
  static final CartService instance = CartService._();

  static const _key = 'cart_items';
  final Map<int, int> _items = {}; // productId -> quantity

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    _items.clear();
    for (final e in list) {
      final parts = e.split(':');
      _items[int.parse(parts[0])] = int.parse(parts[1]);
    }
    notifyListeners();
  }

  Map<int, int> get items => Map.unmodifiable(_items);

  bool inCart(int id) => _items.containsKey(id);
  int quantityOf(int id) => _items[id] ?? 0;

  int get count => _items.length;

  int get totalQuantity => _items.values.fold(0, (a, b) => a + b);

  Future<void> add(int id) async {
    _items[id] = (_items[id] ?? 0) + 1;
    await _save();
  }

  Future<void> decrease(int id) async {
    if (!_items.containsKey(id)) return;
    if (_items[id]! <= 1) {
      _items.remove(id);
    } else {
      _items[id] = _items[id]! - 1;
    }
    await _save();
  }

  Future<void> remove(int id) async {
    _items.remove(id);
    await _save();
  }

  Future<void> clear() async {
    _items.clear();
    await _save();
  }

  Future<void> _save() async {
    notifyListeners(); // update UI quickly
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      _items.entries.map((e) => '${e.key}:${e.value}').toList(),
    );
  }
}