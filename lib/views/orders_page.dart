import 'package:flutter/material.dart';
import '../model/order.dart';
import '../services/order_service.dart';

class OrdersPage extends StatelessWidget {
  static const routeName = '/orders';
  const OrdersPage({super.key});

  String _paymentName(String v) {
    switch (v) {
      case 'cod':
        return 'COD';
      case 'aba':
        return 'ABA Pay';
      case 'card':
        return 'Card';
      default:
        return v;
    }
  }

  String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}  '
          '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Orders',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: ListenableBuilder(
        listenable: OrderService.instance,
        builder: (context, _) {
          final orders = OrderService.instance.orders;
          if (orders.isEmpty) {
            return const Center(child: Text(
                'Not order yet',
              style: TextStyle(color: Colors.red),
            ));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, i) => _orderCard(orders[i]),
          );
        },
      ),
    );
  }

  Widget _orderCard(Order o) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 3)],
      ),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          title: Text(o.id,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text('${_date(o.createdAt)}  •  ${_paymentName(o.payment)}'),
          trailing: Text(
            '\$${o.total.toStringAsFixed(2)}',
            style: const TextStyle(
                color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            for (final it in o.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        it.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Image.asset(
                          'assets/images/no_image.png',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('${it.title}  x${it.qty}',
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                    Text('\$${it.price * it.qty}'),
                  ],
                ),
              ),
            const Divider(),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${o.name}\n${o.phone}\n${o.address}',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}