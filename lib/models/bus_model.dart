import 'package:cloud_firestore/cloud_firestore.dart';

class Bus {
  final String number;
  final String route;
  final double latitude;
  final double longitude;

  Bus({
    required this.number,
    required this.route,
    required this.latitude,
    required this.longitude,
  });

  factory Bus.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Bus(
      number: data['number'] ?? '',
      route: data['route'] ?? 'N/A',
      latitude: (data['latitude'] ?? 0.0).toDouble(),
      longitude: (data['longitude'] ?? 0.0).toDouble(),
    );
  }
}