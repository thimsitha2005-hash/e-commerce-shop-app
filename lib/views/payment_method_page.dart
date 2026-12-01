import 'package:flutter/material.dart';
import '../services/payment_service.dart';

class PaymentMethodPage extends StatelessWidget {
  static const routeName = '/payment-method';
  const PaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Payment Method',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: ListenableBuilder(
        listenable: PaymentService.instance,
        builder: (context, _) {
          final current = PaymentService.instance.method;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Select a default payment method',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _tile(current, 'cod', 'Pay upon delivery(COD)', Icons.money),
              _tile(current, 'aba', 'ABA Pay', Icons.account_balance),
              _tile(current, 'card', 'Credit / Debit Card', Icons.credit_card),
            ],
          );
        },
      ),
    );
  }

  Widget _tile(String current, String value, String title, IconData icon) {
    final selected = current == value;
    return GestureDetector(
      onTap: () => PaymentService.instance.setMethod(value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? Colors.red : Colors.grey.shade300,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? Colors.red : Colors.grey),
            const SizedBox(width: 12),
            Expanded(child: Text(title)),
            if (selected) const Icon(Icons.check_circle, color: Colors.red),
          ],
        ),
      ),
    );
  }
}