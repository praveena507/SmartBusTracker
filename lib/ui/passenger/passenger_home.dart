import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:bus_tracker/providers/passenger_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package.provider/provider.dart';

class PassengerHomeScreen extends StatelessWidget {
  const PassengerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final passengerProvider = context.watch<PassengerProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Bus Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthProvider>().signOut(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                context.read<PassengerProvider>().searchBuses(value);
              },
              decoration: InputDecoration(
                labelText: 'Search by Bus Number or Route',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          // Live Map
          Expanded(
            child: Consumer<PassengerProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.filteredBuses.isEmpty) {
                  return const Center(child: Text('No active buses found.'));
                }
                return GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(17.3850, 78.4867), // Hyderabad
                    zoom: 12,
                  ),
                  markers: provider.filteredBuses.map((bus) {
                    return Marker(
                      markerId: MarkerId(bus.number),
                      position: LatLng(bus.latitude, bus.longitude),
                      infoWindow: InfoWindow(
                        title: 'Bus: ${bus.number}',
                        snippet: 'Route: ${bus.route}',
                      ),
                      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                    );
                  }).toSet(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}