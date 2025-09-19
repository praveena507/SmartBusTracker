import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? _user;
  User? get user => _user;

  bool _isDriver = false;
  bool get isDriver => _isDriver;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? user) async {
    _user = user;
    if (user != null) {
      final userDoc = await _db.collection('users').doc(user.uid).get();
      if (userDoc.exists) {
        _isDriver = userDoc.data()?['isDriver'] ?? false;
      }
    } else {
      _isDriver = false;
    }
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    try {
      _errorMessage = null;
      notifyListeners();
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
  }

  Future<void> signUp(String name, String email, String password, bool isDriver) async {
    try {
      _errorMessage = null;
      notifyListeners();
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        await _db.collection('users').doc(userCredential.user!.uid).set({
          'name': name,
          'email': email,
          'isDriver': isDriver,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}