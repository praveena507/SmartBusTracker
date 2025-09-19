// lib/screens/driver_map.dart

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class DriverMapScreen extends StatelessWidget {
  final String busNumber;

  const DriverMapScreen({super.key, required this.busNumber});

  @override
  Widget build(BuildContext context) {
    final locationProvider = context.watch<LocationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Bus $busNumber - Active Trip'),
        actions: [
          IconButton(
            // FIX: Corrected icon name
            icon: const Icon(Icons.stop_circle_outlined, color: Colors.red),
            onPressed: () {
              context.read<LocationProvider>().stopTracking(busNumber);
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: locationProvider.currentLatLng ?? const LatLng(17.3850, 78.4867),
          zoom: 16,
        ),
        cameraTargetBounds: CameraTargetBounds.unbounded,
        onMapCreated: (GoogleMapController controller) {
          if (locationProvider.currentLatLng != null) {
            controller.animateCamera(CameraUpdate.newLatLng(locationProvider.currentLatLng!));
          }
        },
        myLocationEnabled: true,
        markers: {
          if (locationProvider.currentLatLng != null)
            Marker(
              markerId: const MarkerId('bus_location'),
              position: locationProvider.currentLatLng!,
              infoWindow: InfoWindow(title: 'Bus $busNumber'),
            ),
        },
      ),
    );
  }
}