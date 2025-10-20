import 'package:cloud_firestore/cloud_firestore.dart';

enum ContractStatus {
  pending,
  clientApproved,
  workshopApproved,
  bothApproved,
  rejected,
}

class ContractModel {

  ContractModel({
    required this.id,
    required this.designRequestId,
    required this.clientId,
    required this.clientName,
    required this.workshopId,
    required this.workshopName,
    required this.description,
    required this.price,
    required this.deliveryTime,
    required this.specifications,
    required this.status,
    required this.clientApproved,
    required this.workshopApproved,
    this.clientApprovedAt,
    this.workshopApprovedAt,
    required this.createdAt,
    this.rejectionReason,
    this.rejectionBy,
  });

  factory ContractModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ContractModel(
      id: doc.id,
      designRequestId: data['designRequestId'] ?? '',
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? '',
      workshopId: data['workshopId'] ?? '',
      workshopName: data['workshopName'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      deliveryTime: data['deliveryTime'] ?? '',
      specifications: Map<String, dynamic>.from(data['specifications'] ?? {}),
      status: data['status'] ?? 'pending',
      clientApproved: data['clientApproved'] ?? false,
      workshopApproved: data['workshopApproved'] ?? false,
      clientApprovedAt: data['clientApprovedAt'] != null 
          ? (data['clientApprovedAt'] as Timestamp).toDate() 
          : null,
      workshopApprovedAt: data['workshopApprovedAt'] != null 
          ? (data['workshopApprovedAt'] as Timestamp).toDate() 
          : null,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      rejectionReason: data['rejectionReason'],
      rejectionBy: data['rejectionBy'],
    );
  }
  final String id;
  final String designRequestId;
  final String clientId;
  final String clientName;
  final String workshopId;
  final String workshopName;
  final String description;
  final double price;
  final String deliveryTime;
  final Map<String, dynamic> specifications;
  final String status;
  final bool clientApproved;
  final bool workshopApproved;
  final DateTime? clientApprovedAt;
  final DateTime? workshopApprovedAt;
  final DateTime createdAt;
  final String? rejectionReason;
  final String? rejectionBy;

  Map<String, dynamic> toFirestore() {
    return {
      'designRequestId': designRequestId,
      'clientId': clientId,
      'clientName': clientName,
      'workshopId': workshopId,
      'workshopName': workshopName,
      'description': description,
      'price': price,
      'deliveryTime': deliveryTime,
      'specifications': specifications,
      'status': status,
      'clientApproved': clientApproved,
      'workshopApproved': workshopApproved,
      'clientApprovedAt': clientApprovedAt != null 
          ? Timestamp.fromDate(clientApprovedAt!) 
          : null,
      'workshopApprovedAt': workshopApprovedAt != null 
          ? Timestamp.fromDate(workshopApprovedAt!) 
          : null,
      'createdAt': Timestamp.fromDate(createdAt),
      'rejectionReason': rejectionReason,
      'rejectionBy': rejectionBy,
    };
  }

  ContractModel copyWith({
    bool? clientApproved,
    bool? workshopApproved,
    DateTime? clientApprovedAt,
    DateTime? workshopApprovedAt,
    String? status,
    String? rejectionReason,
    String? rejectionBy,
  }) {
    return ContractModel(
      id: id,
      designRequestId: designRequestId,
      clientId: clientId,
      clientName: clientName,
      workshopId: workshopId,
      workshopName: workshopName,
      description: description,
      price: price,
      deliveryTime: deliveryTime,
      specifications: specifications,
      status: status ?? this.status,
      clientApproved: clientApproved ?? this.clientApproved,
      workshopApproved: workshopApproved ?? this.workshopApproved,
      clientApprovedAt: clientApprovedAt ?? this.clientApprovedAt,
      workshopApprovedAt: workshopApprovedAt ?? this.workshopApprovedAt,
      createdAt: createdAt,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      rejectionBy: rejectionBy ?? this.rejectionBy,
    );
  }
}







