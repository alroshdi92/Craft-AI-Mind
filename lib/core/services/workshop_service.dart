import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/workshop_model.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';

class WorkshopService {

  WorkshopService(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<List<WorkshopModel>> getWorkshops() {
    return _firestore
        .collection('workshops')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => WorkshopModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<WorkshopModel?> getWorkshopById(String id) async {
    final doc = await _firestore.collection('workshops').doc(id).get();
    if (doc.exists) {
      return WorkshopModel.fromFirestore(doc);
    }
    return null;
  }

  Future<void> createWorkshop(WorkshopModel workshop) async {
    await _firestore
        .collection('workshops')
        .doc(workshop.id)
        .set(workshop.toFirestore());
  }

  Future<void> updateWorkshop(String id, Map<String, dynamic> updates) async {
    await _firestore.collection('workshops').doc(id).update(updates);
  }

  Future<void> deleteWorkshop(String id) async {
    await _firestore.collection('workshops').doc(id).delete();
  }
}

final workshopServiceProvider = Provider<WorkshopService>((ref) {
  return WorkshopService(ref.watch(firestoreProvider));
});







