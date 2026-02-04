import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ink_and_wire/features/auth/app_user.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   Future<User?> signIn(String email, String password) async {
//     final result = await _auth.signInWithEmailAndPassword(
//       email: email,
//       password: password,
//     );
//     return result.user;
//   }

//   //   Future<User?> signUp(String email, String password) async {
//   //   final result = await _auth.createUserWithEmailAndPassword(
//   //     email: email,
//   //     password: password,
//   //   );
//   //   return result.user;
//   // }

//   Future<User?> signUp(String email, String password) async {
//     final result = await _auth.createUserWithEmailAndPassword(
//       email: email,
//       password: password,
//     );

//     final user = result.user;

//     if (user != null) {
//       final appUser = AppUser(uid: user.uid, email: email);

//       await _firestore.collection('users').doc(user.uid).set(appUser.toMap());
//     }

//     return user;
//   }
// }



class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Signup
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String dob,
    required String gender,
  }) async {
    UserCredential cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = cred.user!.uid;

    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'dob': dob,
      'gender': gender,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Login
  Future<void> login({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
