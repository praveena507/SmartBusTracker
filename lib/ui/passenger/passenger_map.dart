import 'package:bus_tracker/models/bus_model.dart';
import 'package:bus_tracker/services/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PassengerMapScreen extends StatefulWidget {
  final Bus bus;

  const PassengerMapScreen({super.key, required this.bus});

  @override
  _PassengerMapScreenState createState() => _PassengerMapScreenState();
}

class _PassengerMapScreenState extends State<PassengerMapScreen> {
  GoogleMapController? _mapController;
  final FirebaseService _firebaseService = FirebaseService();
  LatLng? _busLocation;
  String _eta = 'Calculating...';

  @override
  void initState() {
    super.initState();
    _subscribeToBusLocation();
  }

  void _subscribeToBusLocation() {
    _firebaseService.getBusLocationStream(widget.bus.number).listen((location) {
      if (mounted) {
        setState(() {
          _busLocation = LatLng(location.latitude, location.longitude);
        });
        _calculateETA();
        if (_mapController != null) {
          _mapController!.animateCamera(
            CameraUpdate.newLatLng(_busLocation!),
          );
        }
      }
    });
  }

  void _calculateETA() async {
    // This is a simplified ETA calculation
    // In a real app, you would use a routing service like Google Directions API
    if (_busLocation != null) {
      // For demo purposes, we'll use a fixed speed and distance
      // In reality, you would calculate based on route and traffic
      setState(() {
        _eta = 'Approx. 15 min';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bus ${widget.bus.number}'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Estimated Arrival:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  _eta,
                  style: TextStyle(fontSize: 16, color: Colors.blue[700]),
                ),
              ],
            ),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _busLocation ?? const LatLng(0, 0),
                zoom: 15,
              ),
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
              },
              markers: {
                if (_busLocation != null)
                  Marker(
                    markerId: const MarkerId('bus_location'),
                    position: _busLocation!,
                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                    infoWindow: InfoWindow(title: 'Bus ${widget.bus.number}'),
                  ),
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}