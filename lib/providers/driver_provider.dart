import 'dart:async';
import 'package:bus_tracker/services/firebase_service.dart';
import 'package:bus_tracker/services/location_service.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DriverProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final LocationService _locationService = LocationService();
  StreamSubscription<Position>? _positionSubscription;

  LatLng? _currentLatLng;
  LatLng? get currentLatLng => _currentLatLng;

  String? _tripId;
  String? _activeBusNumber;
  String? get activeBusNumber => _activeBusNumber;

  bool get isTripActive => _positionSubscription != null;

  Future<void> startTrip(String busNumber, String route, String driverId) async {
    if (isTripActive) return;

    final hasPermission = await _locationService.handlePermission();
    if (!hasPermission) return;

    _activeBusNumber = busNumber;
    _tripId = await _firebaseService.startTrip(busNumber, route, driverId);

    _positionSubscription = _locationService.getLocationStream().listen((position) {
      _currentLatLng = LatLng(position.latitude, position.longitude);
      if (_tripId != null) {
        _firebaseService.updateBusLocation(busNumber, _tripId!, position.latitude, position.longitude);
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void stopTrip() {
    if (_tripId != null && _activeBusNumber != null) {
      _firebaseService.endTrip(_activeBusNumber!, _tripId!);
    }
    _positionSubscription?.cancel();
    _positionSubscription = null;
    _currentLatLng = null;
    _tripId = null;
    _activeBusNumber = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _positionSubscription?.cancel();
    super.dispose();
  }
}