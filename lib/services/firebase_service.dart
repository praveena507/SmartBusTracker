import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<String> startTrip(String busNumber, String route, String driverId) async {
    DocumentReference tripRef = await _db.collection('trips').add({
      'busNumber': busNumber,
      'route': route,
      'driverId': driverId,
      'startTime': FieldValue.serverTimestamp(),
      'endTime': null,
      'isActive': true,
      'path': [],
      'distance': 0.0,
      'duration': 0,
    });

    await _db.collection('buses').doc(busNumber).set({
      'number': busNumber,
      'route': route,
      'isActive': true,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return tripRef.id;
  }

  Future<void> updateBusLocation(String busNumber, String tripId, double latitude, double longitude) async {
    await _db.collection('buses').doc(busNumber).update({
      'latitude': latitude,
      'longitude': longitude,
      'lastUpdated': FieldValue.serverTimestamp(),
    });

    await _db.collection('trips').doc(tripId).update({
      'path': FieldValue.arrayUnion([
        {'latitude': latitude, 'longitude': longitude, 'timestamp': FieldValue.serverTimestamp()}
      ]),
    });
  }

  Future<void> endTrip(String busNumber, String tripId) async {
    await _db.collection('trips').doc(tripId).update({
      'isActive': false,
      'endTime': FieldValue.serverTimestamp(),
    });

    await _db.collection('buses').doc(busNumber).update({'isActive': false});
  }
}