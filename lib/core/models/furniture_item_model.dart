import 'package:cloud_firestore/cloud_firestore.dart';

class FurnitureItemModel {

  FurnitureItemModel({
    required this.id,
    required this.workshopId,
    required this.name,
    required this.description,
    required this.category,
    required this.imageUrls,
    required this.price,
    required this.dimensions,
    required this.materials,
    required this.color,
    required this.isAvailable,
    required this.createdAt,
  });

  factory FurnitureItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FurnitureItemModel(
      id: doc.id,
      workshopId: data['workshopId'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      price: (data['price'] ?? 0.0).toDouble(),
      dimensions: data['dimensions'] ?? '',
      materials: data['materials'] ?? '',
      color: data['color'] ?? '',
      isAvailable: data['isAvailable'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
  final String id;
  final String workshopId;
  final String name;
  final String description;
  final String category; // e.g., 'chair', 'table', 'cabinet'
  final List<String> imageUrls;
  final double price;
  final String dimensions;
  final String materials;
  final String color;
  final bool isAvailable;
  final DateTime createdAt;

  Map<String, dynamic> toFirestore() {
    return {
      'workshopId': workshopId,
      'name': name,
      'description': description,
      'category': category,
      'imageUrls': imageUrls,
      'price': price,
      'dimensions': dimensions,
      'materials': materials,
      'color': color,
      'isAvailable': isAvailable,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}







