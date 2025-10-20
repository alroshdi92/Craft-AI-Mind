import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/design_request_model.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';

class DesignRequestService {

  DesignRequestService(this._firestore);
  final FirebaseFirestore _firestore;

  Future<void> createDesignRequest(Map<String, dynamic> requestData) async {
    await _firestore.collection('design_requests').add(requestData);
  }

  Stream<List<DesignRequestModel>> getDesignRequestsByClient(String clientId) {
    return _firestore
        .collection('design_requests')
        .where('clientId', isEqualTo: clientId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => DesignRequestModel.fromFirestore(doc))
          .toList();
    });
  }

  Stream<List<DesignRequestModel>> getDesignRequestsByWorkshop(String workshopId) {
    return _firestore
        .collection('design_requests')
        .where('workshopId', isEqualTo: workshopId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => DesignRequestModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<void> updateDesignRequest(String id, Map<String, dynamic> updates) async {
    await _firestore.collection('design_requests').doc(id).update(updates);
  }

  Future<void> deleteDesignRequest(String id) async {
    await _firestore.collection('design_requests').doc(id).delete();
  }

  Stream<List<DesignRequestModel>> getAllDesignRequests() {
    return _firestore
        .collection('design_requests')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => DesignRequestModel.fromFirestore(doc))
          .toList();
    });
  }
}

final designRequestServiceProvider = Provider<DesignRequestService>((ref) {
  return DesignRequestService(ref.watch(firestoreProvider));
});
