import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/contract_model.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';

class ContractService {

  ContractService(this._firestore);
  final FirebaseFirestore _firestore;

  Future<void> createContract(Map<String, dynamic> contractData) async {
    await _firestore.collection('contracts').add(contractData);
  }

  Stream<ContractModel?> getContract(String contractId) {
    return _firestore
        .collection('contracts')
        .doc(contractId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return ContractModel.fromFirestore(doc);
      }
      return null;
    });
  }

  Stream<List<ContractModel>> getContractsByClient(String clientId) {
    return _firestore
        .collection('contracts')
        .where('clientId', isEqualTo: clientId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ContractModel.fromFirestore(doc))
          .toList();
    });
  }

  Stream<List<ContractModel>> getContractsByWorkshop(String workshopId) {
    return _firestore
        .collection('contracts')
        .where('workshopId', isEqualTo: workshopId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ContractModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<void> approveContract(String contractId, {required bool isClientApproval}) async {
    final updates = <String, dynamic>{};
    
    if (isClientApproval) {
      updates['clientApproved'] = true;
      updates['clientApprovedAt'] = FieldValue.serverTimestamp();
    } else {
      updates['workshopApproved'] = true;
      updates['workshopApprovedAt'] = FieldValue.serverTimestamp();
    }

    // Check if both parties have approved
    final contractDoc = await _firestore.collection('contracts').doc(contractId).get();
    if (contractDoc.exists) {
      final contract = ContractModel.fromFirestore(contractDoc);
      final clientApproved = isClientApproval ? true : contract.clientApproved;
      final workshopApproved = isClientApproval ? contract.workshopApproved : true;
      
      if (clientApproved && workshopApproved) {
        updates['status'] = 'both_approved';
      } else if (isClientApproval) {
        updates['status'] = 'client_approved';
      } else {
        updates['status'] = 'workshop_approved';
      }
    }

    await _firestore.collection('contracts').doc(contractId).update(updates);
  }

  Future<void> rejectContract(String contractId, String reason, {required bool isClientRejection}) async {
    final updates = <String, dynamic>{
      'status': 'rejected',
      'rejectionReason': reason,
      'rejectionBy': isClientRejection ? 'client' : 'workshop',
    };

    await _firestore.collection('contracts').doc(contractId).update(updates);
  }

  Future<void> updateContract(String contractId, Map<String, dynamic> updates) async {
    await _firestore.collection('contracts').doc(contractId).update(updates);
  }

  Future<void> deleteContract(String contractId) async {
    await _firestore.collection('contracts').doc(contractId).delete();
  }
}

final contractServiceProvider = Provider<ContractService>((ref) {
  return ContractService(ref.watch(firestoreProvider));
});







