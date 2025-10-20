import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';

class ChatMessage {

  ChatMessage({
    required this.id,
    required this.workshopId,
    required this.content,
    required this.isFromClient,
    required this.senderName,
    required this.timestamp,
  });

  factory ChatMessage.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatMessage(
      id: doc.id,
      workshopId: data['workshopId'] ?? '',
      content: data['content'] ?? '',
      isFromClient: data['isFromClient'] ?? false,
      senderName: data['senderName'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
    );
  }
  final String id;
  final String workshopId;
  final String content;
  final bool isFromClient;
  final String senderName;
  final DateTime timestamp;

  Map<String, dynamic> toFirestore() {
    return {
      'workshopId': workshopId,
      'content': content,
      'isFromClient': isFromClient,
      'senderName': senderName,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}

class ChatService {

  ChatService(this._firestore, this._auth);
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  Stream<List<ChatMessage>> getMessages(String workshopId) {
    return _firestore
        .collection('chat_messages')
        .where('workshopId', isEqualTo: workshopId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatMessage.fromFirestore(doc))
          .toList();
    });
  }

  Future<void> sendMessage({
    required String workshopId,
    required String message,
    required bool isFromClient,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final chatMessage = ChatMessage(
      id: '', // Will be set by Firestore
      workshopId: workshopId,
      content: message,
      isFromClient: isFromClient,
      senderName: user.displayName ?? 'User',
      timestamp: DateTime.now(),
    );

    await _firestore.collection('chat_messages').add(chatMessage.toFirestore());
  }

  Future<void> markAsRead(String workshopId) async {
    // Implementation for marking messages as read
    // This could update a read status field in the messages
  }
}

final chatServiceProvider = Provider<ChatService>((ref) {
  return ChatService(
    ref.watch(firestoreProvider),
    ref.watch(authProvider),
  );
});





