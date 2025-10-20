import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.userType,
    required this.createdAt,
    this.profileImageUrl,
    this.phoneNumber,
    this.address,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? '',
      userType: data['userType'] ?? 'client',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      profileImageUrl: data['profileImageUrl'],
      phoneNumber: data['phoneNumber'],
      address: data['address'],
    );
  }
  final String uid;
  final String email;
  final String fullName;
  final String userType; // 'client' or 'workshop_owner'
  final DateTime createdAt;
  final String? profileImageUrl;
  final String? phoneNumber;
  final String? address;

  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'userType': userType,
      'createdAt': Timestamp.fromDate(createdAt),
      'profileImageUrl': profileImageUrl,
      'phoneNumber': phoneNumber,
      'address': address,
    };
  }
}







