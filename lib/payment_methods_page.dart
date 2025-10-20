import 'package:flutter/material.dart';
import 'success_page.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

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
        title: const Text('Payment', style: TextStyle(color: Colors.black)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _cardPreview(),
          const SizedBox(height: 20),
          const Text('Choose Payment Method', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleMethod(Icons.credit_card, selected: true),
              _circleMethod(Icons.paypal),
              _circleMethod(Icons.phone_iphone),
              _circleMethod(Icons.more_horiz),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Promo Code'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Promo code',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Apply'),
              )
            ],
          ),
          const SizedBox(height: 24),
          _amountRow('Total Payment', '\$86.680', bold: true),
          const SizedBox(height: 12),
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SuccessPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('payment', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardPreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A6AA6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Mansurul hoque', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          SizedBox(height: 12),
          Text('4562   1122   4595   7852', style: TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)),
          SizedBox(height: 12),
          Text('Exp 18/23      CVC 962', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _circleMethod(IconData icon, {bool selected = false}) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: selected ? const Color(0xFF2E7D32) : Colors.white,
      foregroundColor: selected ? Colors.white : Colors.black87,
      child: Icon(icon),
    );
  }

  Widget _amountRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 18 : 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
            color: bold ? const Color(0xFF2E7D32) : Colors.black,
          ),
        ),
      ],
    );
  }
}


