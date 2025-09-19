import 'dart:async';
import 'package:bus_tracker/models/bus_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PassengerProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  StreamSubscription? _busesSubscription;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  List<Bus> _activeBuses = [];
  List<Bus> get activeBuses => _activeBuses;

  PassengerProvider() {
    _listenToActiveBuses();
  }

  void _listenToActiveBuses() {
    _busesSubscription = _db
        .collection('buses')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .listen((snapshot) {
      _activeBuses = snapshot.docs.map((doc) => Bus.fromFirestore(doc)).toList();
      _isLoading = false;
      notifyListeners();
    }, onError: (error) {
      print("Error listening to buses: $error");
      _isLoading = false;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _busesSubscription?.cancel();
    super.dispose();
  }
}