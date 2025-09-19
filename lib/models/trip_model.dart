import 'package:cloud_firestore/cloud_firestore.dart'; // <-- THE FIX IS HERE

class Trip {
  final String tripId;
  final String busNumber;
  final String route;
  final String driverId;
  final Timestamp startTime;
  final Timestamp? endTime;
  final bool isActive;
  final List<Map<String, dynamic>> path;

  Trip({
    required this.tripId,
    required this.busNumber,
    required this.route,
    required this.driverId,
    required this.startTime,
    this.endTime,
    required this.isActive,
    required this.path,
  });

  factory Trip.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Trip(
      tripId: doc.id,
      busNumber: data['busNumber'] ?? '',
      route: data['route'] ?? '',
      driverId: data['driverId'] ?? '',
      startTime: data['startTime'] ?? Timestamp.now(),
      endTime: data['endTime'],
      isActive: data['isActive'] ?? false,
      // Convert the list from Firestore to the correct type
      path: List<Map<String, dynamic>>.from(data['path'] ?? []),
    );
  }
}