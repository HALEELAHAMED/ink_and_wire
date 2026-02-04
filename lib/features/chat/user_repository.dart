import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ink_and_wire/features/auth/app_user.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Stream<List<AppUser>> getUsers() {
    return _firestore.collection('users').snapshots().map((snapshot) {
      print('🔥 Firestore docs count: ${snapshot.docs.length}');
      for (var doc in snapshot.docs) {
        print('📄 Doc data: ${doc.data()}');
      }
      return snapshot.docs.map((doc) => AppUser.fromMap(doc.data())).toList();
    });
  }

  String getChatId(String uid1, String uid2) {
    return uid1.compareTo(uid2) < 0 ? '${uid1}_$uid2' : '${uid2}_$uid1';
  }
}
