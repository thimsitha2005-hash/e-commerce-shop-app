import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/order.dart';

class OrderService extends ChangeNotifier {
  OrderService._();
  static final OrderService instance = OrderService._();

  static const _key = 'orders';
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    _orders
      ..clear()
      ..addAll(list.map((s) => Order.fromJson(jsonDecode(s))));
    notifyListeners();
  }

  Future<void> add(Order order) async {
    _orders.insert(0, order);
    await _save();
  }

  Future<void> clear() async {
    _orders.clear();
    await _save();
  }

  Future<void> _save() async {
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      _orders.map((o) => jsonEncode(o.toJson())).toList(),
    );
  }
}