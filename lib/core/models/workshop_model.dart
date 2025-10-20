import 'package:cloud_firestore/cloud_firestore.dart';

class WorkshopModel {

  WorkshopModel({
    required this.id,
    required this.name,
    required this.description,
    required this.ownerId,
    required this.ownerName,
    required this.address,
    required this.phoneNumber,
    required this.email,
    required this.imageUrls,
    required this.rating,
    required this.reviewCount,
    required this.specialties,
    required this.isActive,
    required this.createdAt,
    this.location,
  });

  factory WorkshopModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return WorkshopModel(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      ownerId: data['ownerId'] ?? '',
      ownerName: data['ownerName'] ?? '',
      address: data['address'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      email: data['email'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewCount: data['reviewCount'] ?? 0,
      specialties: List<String>.from(data['specialties'] ?? []),
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      location: data['location'] as GeoPoint?,
    );
  }
  final String id;
  final String name;
  final String description;
  final String ownerId;
  final String ownerName;
  final String address;
  final String phoneNumber;
  final String email;
  final List<String> imageUrls;
  final double rating;
  final int reviewCount;
  final List<String> specialties; // e.g., ['chairs', 'tables', 'cabinets']
  final bool isActive;
  final DateTime createdAt;
  final GeoPoint? location;

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'address': address,
      'phoneNumber': phoneNumber,
      'email': email,
      'imageUrls': imageUrls,
      'rating': rating,
      'reviewCount': reviewCount,
      'specialties': specialties,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'location': location,
    };
  }
}







