import 'package:flutter/material.dart';
import 'payment_methods_page.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text('Checkout', style: TextStyle(color: Colors.black)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Shipping To', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _addressCard('Home Address', '269) 444-6853\nRoad Number 5649 Akali', selected: true),
          const SizedBox(height: 12),
          _addressCard('Office Address', '259- 444-6853\n3578 H Blog Shekh Para'),
          const SizedBox(height: 20),
          const Text('Payment Method', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _methodTile(Icons.credit_card, 'Credit Card', selected: true),
          const SizedBox(height: 8),
          _methodTile(Icons.payment, 'Paypal'),
          const SizedBox(height: 8),
          _methodTile(Icons.phone_iphone, 'Apple Pay'),
          const SizedBox(height: 8),
          _methodTile(Icons.more_horiz, 'All 12 Methods'),
          const SizedBox(height: 20),
          _amountRow('Item Total', '\$367.85'),
          _amountRow('Delivery Fee', '\$80'),
          const Divider(height: 24),
          _amountRow('Total', '\$447.99', bold: true),
          const SizedBox(height: 16),
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentMethodsPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Payment', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addressCard(String title, String subtitle, {bool selected = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: selected ? const Color(0xFF2E7D32) : Colors.grey,
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.edit_outlined, color: Colors.grey),
      ),
    );
  }

  Widget _methodTile(IconData icon, String title, {bool selected = false}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: selected ? const Color(0xFF2E7D32) : Colors.grey),
        title: Text(title),
        trailing: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: selected ? const Color(0xFF2E7D32) : Colors.grey,
        ),
      ),
    );
  }

  Widget _amountRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 18 : 14,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
              color: bold ? const Color(0xFF2E7D32) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}


