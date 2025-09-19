import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:bus_tracker/providers/driver_provider.dart';
import 'package:bus_tracker/screens/driver_map_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  final _busNumberController = TextEditingController();
  final _routeController = TextEditingController();

  @override
  void dispose() {
    _busNumberController.dispose();
    _routeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final driverProvider = context.watch<DriverProvider>();

    // If a trip is already active, navigate straight to the map screen
    if (driverProvider.isTripActive) {
      return const DriverMapScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: () => authProvider.signOut())],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Start Your Trip', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 20),
            TextField(controller: _busNumberController, decoration: const InputDecoration(labelText: 'Bus Number (e.g., BUS_101)')),
            const SizedBox(height: 16),
            TextField(controller: _routeController, decoration: const InputDecoration(labelText: 'Route (e.g., Downtown - Uptown)')),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                final busNumber = _busNumberController.text.trim();
                final route = _routeController.text.trim();
                final driverId = authProvider.user?.uid;
                if (busNumber.isNotEmpty && route.isNotEmpty && driverId != null) {
                  context.read<DriverProvider>().startTrip(busNumber, route, driverId);
                }
              },
              child: const Text('Start Trip'),
            ),
          ],
        ),
      ),
    );
  }
}