import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/furniture_item_model.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';

class FurnitureService {

  FurnitureService(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<List<FurnitureItemModel>> getFurnitureByWorkshop(String workshopId) {
    return _firestore
        .collection('furniture_items')
        .where('workshopId', isEqualTo: workshopId)
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => FurnitureItemModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<FurnitureItemModel?> getFurnitureById(String id) async {
    final doc = await _firestore.collection('furniture_items').doc(id).get();
    if (doc.exists) {
      return FurnitureItemModel.fromFirestore(doc);
    }
    return null;
  }

  Future<void> createFurnitureItem(FurnitureItemModel item) async {
    await _firestore
        .collection('furniture_items')
        .doc(item.id)
        .set(item.toFirestore());
  }

  Future<void> updateFurnitureItem(String id, Map<String, dynamic> updates) async {
    await _firestore.collection('furniture_items').doc(id).update(updates);
  }

  Future<void> deleteFurnitureItem(String id) async {
    await _firestore.collection('furniture_items').doc(id).delete();
  }
}

final furnitureServiceProvider = Provider<FurnitureService>((ref) {
  return FurnitureService(ref.watch(firestoreProvider));
});







