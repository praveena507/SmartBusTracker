import 'package:bus_tracker/screens/login_screen.dart';
import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to Bus Tracker', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              icon: const Icon(Icons.drive_eta),
              label: const Text('I am a Driver'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen(isDriver: true))),
              style: ElevatedButton.styleFrom(minimumSize: const Size(220, 50)),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.person),
              label: const Text('I am a Passenger'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen(isDriver: false))),
              style: ElevatedButton.styleFrom(minimumSize: const Size(220, 50)),
            ),
          ],
        ),
      ),
    );
  }
}