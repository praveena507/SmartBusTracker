// lib/screens/driver_home.dart

import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'driver_map.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  final TextEditingController _busNumberController = TextEditingController();
  final TextEditingController _routeController = TextEditingController();

  @override
  void dispose() {
    _busNumberController.dispose();
    _routeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authProvider.signOut(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Start Your Trip', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 20),
            TextField(controller: _busNumberController, decoration: const InputDecoration(labelText: 'Bus Number', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _routeController, decoration: const InputDecoration(labelText: 'Route', border: OutlineInputBorder())),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              onPressed: () {
                final busNumber = _busNumberController.text.trim();
                final route = _routeController.text.trim();
                final driverId = authProvider.user?.uid;

                if (busNumber.isNotEmpty && route.isNotEmpty && driverId != null) {
                  Provider.of<LocationProvider>(context, listen: false).startTracking(busNumber, route, driverId);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // FIX: 'const' keyword removed
                      builder: (context) => DriverMapScreen(busNumber: busNumber),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter all details')));
                }
              },
              child: const Text('Start Trip', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}