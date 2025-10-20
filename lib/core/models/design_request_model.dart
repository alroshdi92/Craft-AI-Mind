import 'package:cloud_firestore/cloud_firestore.dart';

enum DesignRequestStatus {
  pending,
  approved,
  rejected,
  inProgress,
  completed,
}

class DesignRequestModel {

  DesignRequestModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.workshopId,
    required this.workshopName,
    required this.description,
    required this.inputType,
    this.voiceTranscript,
    this.inputImages,
    required this.generatedImages,
    required this.status,
    this.rejectionReason,
    this.measurements,
    this.specialInstructions,
    required this.createdAt,
    this.updatedAt,
    this.contractId,
  });

  factory DesignRequestModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DesignRequestModel(
      id: doc.id,
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? '',
      workshopId: data['workshopId'] ?? '',
      workshopName: data['workshopName'] ?? '',
      description: data['description'] ?? '',
      inputType: data['inputType'] ?? 'text',
      voiceTranscript: data['voiceTranscript'],
      inputImages: data['inputImages'] != null 
          ? List<String>.from(data['inputImages']) 
          : null,
      generatedImages: List<String>.from(data['generatedImages'] ?? []),
      status: data['status'] ?? 'pending',
      rejectionReason: data['rejectionReason'],
      measurements: data['measurements'] != null 
          ? Map<String, dynamic>.from(data['measurements']) 
          : null,
      specialInstructions: data['specialInstructions'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null 
          ? (data['updatedAt'] as Timestamp).toDate() 
          : null,
      contractId: data['contractId'],
    );
  }
  final String id;
  final String clientId;
  final String clientName;
  final String workshopId;
  final String workshopName;
  final String description;
  final String inputType; // 'text', 'voice', 'image'
  final String? voiceTranscript;
  final List<String>? inputImages;
  final List<String> generatedImages;
  final String status;
  final String? rejectionReason;
  final Map<String, dynamic>? measurements;
  final String? specialInstructions;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? contractId;

  Map<String, dynamic> toFirestore() {
    return {
      'clientId': clientId,
      'clientName': clientName,
      'workshopId': workshopId,
      'workshopName': workshopName,
      'description': description,
      'inputType': inputType,
      'voiceTranscript': voiceTranscript,
      'inputImages': inputImages,
      'generatedImages': generatedImages,
      'status': status,
      'rejectionReason': rejectionReason,
      'measurements': measurements,
      'specialInstructions': specialInstructions,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'contractId': contractId,
    };
  }

  DesignRequestModel copyWith({
    String? status,
    String? rejectionReason,
    List<String>? generatedImages,
    Map<String, dynamic>? measurements,
    String? specialInstructions,
    String? contractId,
  }) {
    return DesignRequestModel(
      id: id,
      clientId: clientId,
      clientName: clientName,
      workshopId: workshopId,
      workshopName: workshopName,
      description: description,
      inputType: inputType,
      voiceTranscript: voiceTranscript,
      inputImages: inputImages,
      generatedImages: generatedImages ?? this.generatedImages,
      status: status ?? this.status,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      measurements: measurements ?? this.measurements,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      contractId: contractId ?? this.contractId,
    );
  }
}







