import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:bus_tracker/screens/driver_home_screen.dart';
import 'package:bus_tracker/screens/passenger_home_screen.dart';
import 'package:bus_tracker/screens/role_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    if (authProvider.user == null) {
      return const RoleSelectionScreen();
    } else {
      return authProvider.isDriver ? const DriverHomeScreen() : const PassengerHomeScreen();
    }
  }
}