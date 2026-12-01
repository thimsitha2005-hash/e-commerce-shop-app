import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/cart_service.dart';
import '../services/favorite_service.dart';
import '../services/order_service.dart';

class SettingsPage extends StatefulWidget {
  static const routeName = '/settings';
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const _notifKey = 'notifications_enabled';
  bool _notif = true;

  @override
  void initState() {
    super.initState();
    _loadNotif();
  }

  Future<void> _loadNotif() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _notif = prefs.getBool(_notifKey) ?? true);
  }

  Future<void> _setNotif(bool v) async {
    setState(() => _notif = v);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, v);
  }

  Future<void> _confirm(String message, Future<void> Function() action) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm'),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Agree',
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (ok == true) {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Already')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            value: _notif,
            activeColor: Colors.red,
            onChanged: _setNotif,
            secondary: const Icon(Icons.notifications_active_outlined),
            title: const Text('Notifications'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text('Clear Favorite'),
            onTap: () => _confirm(
                'Remove all favorite products?', FavoriteService.instance.clear),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: const Text('Clear Cart'),
            onTap: () =>
                _confirm('Remove all products from the cart?', CartService.instance.clear),
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Delete Orders'),
            onTap: () => _confirm(
                'Delete all order history?', OrderService.instance.clear),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Version'),
            trailing: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}