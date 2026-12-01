import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentService extends ChangeNotifier {
  PaymentService._();
  static final PaymentService instance = PaymentService._();

  static const _key = 'default_payment';
  String _method = 'cod';

  String get method => _method;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _method = prefs.getString(_key) ?? 'cod';
    notifyListeners();
  }

  Future<void> setMethod(String m) async {
    _method = m;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, m);
  }
}