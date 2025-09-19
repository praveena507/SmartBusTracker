import 'package:cloud_firestore/cloud_firestore.dart'; // <-- CORRECTED IMPORT

class UserModel {
  final String uid;
  final String email;
  final String name;
  final bool isDriver;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.isDriver,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      isDriver: data['isDriver'] ?? false,
    );
  }
}
