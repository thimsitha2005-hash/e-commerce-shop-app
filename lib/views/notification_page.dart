import 'package:flutter/material.dart';
import '../model/app_notification.dart';
import '../services/notification_service.dart';
import 'orders_page.dart';

class NotificationPage extends StatelessWidget {
  static const routeName = '/notification';
  const NotificationPage({super.key});

  IconData _icon(String type) {
    switch (type) {
      case 'order':
        return Icons.shopping_bag_outlined;
      case 'favorite':
        return Icons.favorite_border;
      case 'cart':
        return Icons.shopping_cart_outlined;
      default:
        return Icons.notifications_none;
    }
  }

  String _timeAgo(DateTime d) {
    final diff = DateTime.now().difference(d);
    if (diff.inMinutes < 1) return 'Just';
    if (diff.inMinutes < 60) return '${diff.inMinutes} A minute ago';
    if (diff.inHours < 24) return '${diff.inHours} One hour ago';
    return '${diff.inDays} The other day';
  }

  @override
  Widget build(BuildContext context) {
    final service = NotificationService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'read') service.markAllRead();
              if (v == 'clear') service.clear();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'read', child: Text('read all')),
              PopupMenuItem(value: 'clear', child: Text('clear all')),
            ],
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) {
          final items = service.items;

          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_off_outlined,
                      size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No messages yet'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (context, i) => _tile(context, items[i], service),
          );
        },
      ),
    );
  }

  Widget _tile(
      BuildContext context, AppNotification n, NotificationService service) {
    return Dismissible(
      key: ValueKey(n.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => service.remove(n.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: GestureDetector(
        onTap: () {
          service.markRead(n.id);
          if (n.type == 'order') {
            Navigator.pushNamed(context, OrdersPage.routeName);
          }
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: n.isRead ? Colors.white : const Color(0xFFFFF1F1),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 3)],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(_icon(n.type), color: Colors.red),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n.title,
                      style: TextStyle(
                        fontWeight:
                        n.isRead ? FontWeight.w500 : FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(n.body,
                        style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 4),
                    Text(
                      _timeAgo(n.createdAt),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              if (!n.isRead)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: CircleAvatar(radius: 5, backgroundColor: Colors.red),
                ),
            ],
          ),
        ),
      ),
    );
  }
}