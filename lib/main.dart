import 'package:bus_tracker/providers/auth_provider.dart';
import 'package:bus_tracker/providers/driver_provider.dart';
import 'package:bus_tracker/providers/passenger_provider.dart';
import 'package:bus_tracker/screens/auth_gate.dart';
import 'package:bus_tracker/utils/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DriverProvider()),
        ChangeNotifierProvider(create: (_) => PassengerProvider()),
      ],
      child: MaterialApp(
        title: 'Bus Tracker',
        debugShowCheckedModeBanner: false,
        theme: appTheme, // Using the custom theme
        home: const AuthGate(),
      ),
    );
  }
}