import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:bus_tracker/providers/passenger_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class PassengerHomeScreen extends StatelessWidget {
  const PassengerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final passengerProvider = context.watch<PassengerProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Bus Tracker'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: () => context.read<AuthProvider>().signOut())],
      ),
      body: passengerProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(17.3850, 78.4867), // Default map center: Hyderabad
          zoom: 12,
        ),
        myLocationButtonEnabled: true,
        markers: passengerProvider.activeBuses.map((bus) {
          return Marker(
            markerId: MarkerId(bus.number),
            position: LatLng(bus.latitude, bus.longitude),
            infoWindow: InfoWindow(title: bus.number, snippet: bus.route),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          );
        }).toSet(),
      ),
    );
  }
}