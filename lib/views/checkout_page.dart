import 'package:flutter/material.dart';

import '../model/order.dart';
import '../model/products.dart';
import '../services/cart_service.dart';
import '../services/notification_service.dart';
import '../services/order_service.dart';
import '../services/payment_service.dart';
import 'order_success_page.dart';

class CheckoutArgs {
  final List<Product> products;
  CheckoutArgs(this.products);
}

class CheckoutPage extends StatefulWidget {
  static const routeName = '/checkout';
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  String _payment = const ['cod', 'aba', 'card'].contains(PaymentService.instance.method)
      ? PaymentService.instance.method
      : 'cod';
  bool _isPlacing = false;

  static const double shippingFee = 1.5;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _placeOrder(List<Product> products, double total) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isPlacing = true);

    try {
      await Future.delayed(const Duration(seconds: 1));

      final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';
      final cart = CartService.instance;

      final order = Order(
        id: orderId,
        createdAt: DateTime.now(),
        name: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        payment: _payment,
        shipping: shippingFee,
        total: total,
        items: products
            .map((p) => OrderItem(
          productId: p.id,
          title: p.title,
          image: p.images.isNotEmpty ? p.images.first : p.thumbnail,
          price: p.price,
          qty: cart.quantityOf(p.id),
        ))
            .toList(),
      );

      await OrderService.instance.add(order);
      await cart.clear();

      await NotificationService.instance.push(
        title: 'Order successful',
        body: 'Order $orderId Total \$${total.toStringAsFixed(2)} Received',
        type: 'order',
      );

      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        OrderSuccessPage.routeName,
            (route) => false,
        arguments: {'orderId': orderId, 'total': total},
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order failed.Please try again.')),
      );
    } finally {
      if (mounted) setState(() => _isPlacing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as CheckoutArgs?;
    if (args == null) {
      return const Scaffold(
        body: Center(child: Text('Not product for Checkout')),
      );
    }

    final cart = CartService.instance;

    final subtotal = args.products.fold<double>(
      0,
          (sum, p) => sum + p.price * cart.quantityOf(p.id),
    );
    final total = subtotal + shippingFee;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _sectionTitle('1. Shipping Information'),
            _field(
              controller: _nameCtrl,
              label: 'Full name',
              icon: Icons.person_outline,
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Name' : null,
            ),
            _field(
              controller: _phoneCtrl,
              label: 'Phone number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Please enter your phone number.';
                if (v.trim().length < 8) return 'Invalid phone number';
                return null;
              },
            ),
            _field(
              controller: _addressCtrl,
              label: 'Address',
              icon: Icons.location_on_outlined,
              maxLines: 3,
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Please enter the address' : null,
            ),
            const SizedBox(height: 16),
            _sectionTitle('2. Payment Methods'),
            _paymentTile('cod', 'Payment upon delivery (COD)', Icons.money),
            _paymentTile('aba', 'ABA Pay', Icons.account_balance),
            _paymentTile('card', 'Credit / Debit Card', Icons.credit_card),
            const SizedBox(height: 16),
            _sectionTitle('3. Order Summary'),
            _buildSummary(args.products, cart, subtotal, total),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 4)],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed:
              _isPlacing ? null : () => _placeOrder(args.products, total),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: _isPlacing
                  ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : Text(
                'Place Order  •  \$${total.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget _paymentTile(String value, String title, IconData icon) {
    final selected = _payment == value;
    return GestureDetector(
      onTap: () => setState(() => _payment = value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? Colors.red : Colors.grey.shade300,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? Colors.red : Colors.grey,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title)),
            Radio<String>(
              value: value,
              groupValue: _payment,
              activeColor: Colors.red,
              onChanged: (v) => setState(() => _payment = v!),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary(
      List<Product> products,
      CartService cart,
      double subtotal,
      double total,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 3)],
      ),
      child: Column(
        children: [
          for (final p in products)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${p.title}  x${cart.quantityOf(p.id)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text('\$${(p.price * cart.quantityOf(p.id)).toStringAsFixed(2)}'),
                ],
              ),
            ),
          const Divider(),
          _summaryRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
          _summaryRow('Shipping cost', '\$${shippingFee.toStringAsFixed(2)}'),
          const Divider(),
          _summaryRow(
            'Total',
            '\$${total.toStringAsFixed(2)}',
            bold: true,
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, Color? color}) {
    final style = TextStyle(
      fontSize: bold ? 18 : 15,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      color: color,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}