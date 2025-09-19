import 'package:bus_tracker/providers/driver_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class DriverMapScreen extends StatelessWidget {
  const DriverMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final driverProvider = context.watch<DriverProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Trip Active: ${driverProvider.activeBusNumber ?? "..."}'),
        automaticallyImplyLeading: false,
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.stop_circle_outlined, color: Colors.white),
            label: const Text('End Trip', style: TextStyle(color: Colors.white)),
            onPressed: () => context.read<DriverProvider>().stopTrip(),
          )
        ],
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: driverProvider.currentLatLng ?? const LatLng(17.3850, 78.4867),
          zoom: 16,
        ),
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        onMapCreated: (controller) {
          if (driverProvider.currentLatLng != null) {
            controller.animateCamera(CameraUpdate.newLatLng(driverProvider.currentLatLng!));
          }
        },
        markers: {
          if (driverProvider.currentLatLng != null)
            Marker(
              markerId: MarkerId(driverProvider.activeBusNumber ?? 'bus'),
              position: driverProvider.currentLatLng!,
              infoWindow: const InfoWindow(title: 'My Location'),
            )
        },
      ),
    );
  }
}