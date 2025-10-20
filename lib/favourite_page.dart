import 'package:flutter/material.dart';
import 'product_detail_page.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  // Sample favorite products data
  final List<Map<String, dynamic>> _favoriteProducts = [
    {
      'name': 'Rotating Lounge Chair',
      'designer': 'Modern Design',
      'price': '\$39.00',
      'backgroundColor': const Color(0xFFFFD54F), // Yellow
      'isFavorited': true,
    },
    {
      'name': 'Trapeziam Arm Chair',
      'designer': 'Classic Style',
      'price': '\$36.00',
      'backgroundColor': const Color(0xFF4CAF50), // Green
      'isFavorited': true,
    },
    {
      'name': 'Corada D3 Lounge Chair',
      'designer': 'Contemporary',
      'price': '\$45.21',
      'backgroundColor': const Color(0xFFBDBDBD), // Grey
      'isFavorited': true,
    },
    {
      'name': 'Pearl Beading Fur Textured',
      'designer': 'Luxury Design',
      'price': '\$29.68',
      'backgroundColor': const Color(0xFF9E9E9E), // Dark Grey
      'isFavorited': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Favourite',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C2C2C),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // Handle favorite management
              _showClearAllDialog();
            },
            icon: const Icon(
              Icons.favorite_border,
              color: Color(0xFF2C2C2C),
            ),
          ),
        ],
      ),
      body: _favoriteProducts.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Color(0xFF666666),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No favourite products yet!',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF666666),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add products to your favorites',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.7,
              ),
              itemCount: _favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = _favoriteProducts[index];
                return _buildProductCard(
                  product['name']!,
                  product['designer']!,
                  product['price']!,
                  product['backgroundColor']!,
                  product['isFavorited']!,
                  index,
                );
              },
            ),
    );
  }

  Widget _buildProductCard(
      String name, String designer, String price, Color backgroundColor, bool isFavorited, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              productName: name,
              designer: designer,
              price: price,
              backgroundColor: backgroundColor,
              description: _getProductDescription(name),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 160,
                  decoration: BoxDecoration(
                    color: backgroundColor.withOpacity(0.1),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.chair,
                      size: 60,
                      color: backgroundColor,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _favoriteProducts[index]['isFavorited'] = !isFavorited;
                        if (!isFavorited) {
                          _favoriteProducts.removeAt(index);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavorited ? Icons.favorite : Icons.favorite_border,
                        color: isFavorited ? Colors.red : const Color(0xFF666666),
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C2C2C),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    designer,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF666666),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2E7D32),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.shopping_bag_outlined,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getProductDescription(String productName) {
    switch (productName) {
      case 'Rotating Lounge Chair':
        return 'A modern rotating lounge chair with comfortable seating and elegant design.';
      case 'Trapeziam Arm Chair':
        return 'Classic trapezium-shaped armchair with premium materials and timeless appeal.';
      case 'Corada D3 Lounge Chair':
        return 'Contemporary lounge chair featuring innovative design and superior comfort.';
      case 'Pearl Beading Fur Textured':
        return 'Luxury textured chair with pearl beading details for an elegant touch.';
      default:
        return 'A beautifully crafted piece of furniture that combines style and functionality.';
    }
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear All Favorites'),
          content: const Text('Are you sure you want to remove all items from your favorites?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _favoriteProducts.clear();
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All favorites cleared'),
                    backgroundColor: Color(0xFF2E7D32),
                  ),
                );
              },
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    );
  }
}
