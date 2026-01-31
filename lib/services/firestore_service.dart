import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirestoreService {
  final CollectionReference users =
  FirebaseFirestore.instance.collection('users');

  // Add
  Future<void> addUser(String name, String email) {
    return users.add({
      'name': name,
      'email': email,
    });
  }

  // Read
  Stream<List<UserModel>> getUsers() {
    return users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(
            doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  // Delete 
  Future<void> deleteUser(String id) {
    return users.doc(id).delete();
  }
}