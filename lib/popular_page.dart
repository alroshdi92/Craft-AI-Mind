import 'package:flutter/material.dart';

class PopularPage extends StatelessWidget {
  const PopularPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _Item('Levi Armchair', 'Cultured White', 279.95, const Color(0xFF81C784)),
      _Item('Hiro Armchair', 'Cultured White', 258.91, const Color(0xFFE0A800)),
      _Item('Slipcove Armchair', 'Hatil-Loren', 369.86, const Color(0xFFB39DDB)),
      _Item('Rose Armchair', 'Regal Furniture', 258.91, const Color(0xFFFFCC80)),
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
        title: const Text('Popular', style: TextStyle(color: Colors.black)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) => _tile(items[i]),
      ),
    );
  }

  Widget _tile(_Item item){
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: item.color.withOpacity(0.15), child: Icon(Icons.chair, color: item.color)),
        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(item.subtitle),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('\$${item.price.toStringAsFixed(2)}', style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            OutlinedButton(onPressed: (){}, child: const Icon(Icons.favorite_border, size: 16)),
          ],
        ),
      ),
    );
  }
}

class _Item{
  final String title; final String subtitle; final double price; final Color color;
  _Item(this.title, this.subtitle, this.price, this.color);
}


