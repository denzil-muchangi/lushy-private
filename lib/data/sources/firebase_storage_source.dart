import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageSource {
  final FirebaseStorage _storage;

  FirebaseStorageSource(this._storage);

  Future<String> uploadProfileImage(String uid, File file) async {
    final ref = _storage.ref().child('profiles').child(uid).child('profile_pic.jpg');
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
