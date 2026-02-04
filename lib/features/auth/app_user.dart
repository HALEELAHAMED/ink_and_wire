class AppUser {
  final String uid;
  final String email;
  final String userName;

  AppUser({required this.uid, required this.email, required this.userName});

  Map<String, dynamic> toMap() {
    return {'uid': uid, 'email': email};
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(uid: map['uid'], email: map['email'], userName: map['name']);
  }
}
