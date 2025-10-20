import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _CategoryItem('Minimalist Chair', '126 products', Icons.chair_alt, const Color(0xFF2E7D32)),
      _CategoryItem('Hiro Arm Chair', '236 products', Icons.event_seat, const Color(0xFFE0A800)),
      _CategoryItem('Florence Chair', '375 products', Icons.chair, const Color(0xFF6C63FF)),
      _CategoryItem('Pearlystic Chair', '296 products', Icons.weekend, const Color(0xFF26A69A)),
      _CategoryItem('Arm Oxer Chair', '946 products', Icons.chair_outlined, const Color(0xFF455A64)),
    ];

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
        title: const Text('Categories', style: TextStyle(color: Colors.black)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.color.withOpacity(0.12),
                foregroundColor: item.color,
                child: Icon(item.icon),
              ),
              title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(item.subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              trailing: const Icon(Icons.chevron_right),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}

class _CategoryItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  _CategoryItem(this.title, this.subtitle, this.icon, this.color);
}


