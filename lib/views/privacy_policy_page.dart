import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  static const routeName = '/privacy-policy';
  const PrivacyPolicyPage({super.key});

  static const _sections = <MapEntry<String, String>>[
    MapEntry('Information We Collect',
        'We collect information such as your name, phone number, and address—which you provide when placing an order—for the purpose of delivering goods.'),
    MapEntry('How we use information',
        'Information is used for order processing, customer communication, and service improvement.'),
    MapEntry('Data Storage',
        'Data such as your cart, favorites, and order history are stored on your device. You can delete them in Settings.'),
    MapEntry('Information sharing',
        'We do not sell or share your personal information with third parties without your permission, except where necessary for shipping.'),
    MapEntry('Your Rights',
        'You have the right to request to view, correct, or delete your personal data at any time.'),
    MapEntry('Contact',
        'If you have any questions regarding the privacy policy, please contact support@eshop.com.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (int i = 0; i < _sections.length; i++) ...[
            Text('${i + 1}. ${_sections[i].key}',
                style:
                const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(_sections[i].value,
                style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 18),
          ],
        ],
      ),
    );
  }
}