import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/user_repository.dart';
import '../models/user_model.dart';

class FirestoreUserRepository implements UserRepository {
  final FirebaseFirestore _firestore;

  FirestoreUserRepository(this._firestore);

  @override
  Future<void> createUserProfile(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toMap());
  }

  @override
  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> updateProfile(String uid, {String? bio, List<String>? socialLinks, String? role, String? profileImageUrl}) async {
    final data = <String, dynamic>{};
    if (bio != null) data['bio'] = bio;
    if (socialLinks != null) data['socialLinks'] = socialLinks;
    if (role != null) data['role'] = role;
    if (profileImageUrl != null) data['profileImageUrl'] = profileImageUrl;
    
    await _firestore.collection('users').doc(uid).update(data);
  }

  @override
  Future<void> updateTokens(String uid, int newTokenBalance) async {
    await _firestore.collection('users').doc(uid).update({'tokens': newTokenBalance});
  }

  @override
  Future<void> buyTokens(String uid, int tokenAmount) async {
    await _firestore.runTransaction((transaction) async {
      final userDoc = await transaction.get(_firestore.collection('users').doc(uid));
      final currentTokens = userDoc.data()?['tokens'] ?? 0;
      transaction.update(_firestore.collection('users').doc(uid), {'tokens': currentTokens + tokenAmount});
    });
  }

  @override
  Future<void> sendGift(String fromUid, String toUid, int tokenAmount) async {
    await _firestore.runTransaction((transaction) async {
      final fromDoc = await transaction.get(_firestore.collection('users').doc(fromUid));
      final toDoc = await transaction.get(_firestore.collection('users').doc(toUid));
      
      final fromTokens = fromDoc.data()?['tokens'] ?? 0;
      final toTokens = toDoc.data()?['tokens'] ?? 0;
      
      if (fromTokens < tokenAmount) throw Exception("Insufficient tokens");
      
      transaction.update(_firestore.collection('users').doc(fromUid), {'tokens': fromTokens - tokenAmount});
      transaction.update(_firestore.collection('users').doc(toUid), {'tokens': toTokens + tokenAmount});
      
      // Also record transaction
      final newTxRef = _firestore.collection('transactions').doc();
      transaction.set(newTxRef, {
        'fromUid': fromUid,
        'toUid': toUid,
        'amount': tokenAmount,
        'type': 'gift',
        'timestamp': FieldValue.serverTimestamp(),
      });
    });
  }

  @override
  Future<List<UserModel>> getCreators() async {
    final snapshot = await _firestore
        .collection('users')
        .where('role', isEqualTo: 'creator')
        .get();
    return snapshot.docs.map((doc) => UserModel.fromMap(doc.data())).toList();
  }
}
