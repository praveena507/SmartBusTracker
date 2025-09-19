import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// MOCK CLASSES FOR DEMONSTRATION
// These will be replaced by actual packages in a real project
class AuthProvider with ChangeNotifier {
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  var user; // This would be a Firebase User object
}
class LocationProvider with ChangeNotifier {}
class BusProvider with ChangeNotifier {}

final ThemeData appTheme = ThemeData(
  primaryColor: const Color(0xFF1976D2),
  scaffoldBackgroundColor: const Color(0xFF0F172A),
  fontFamily: 'Roboto',
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0F172A),
    elevation: 0,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  cardTheme: const CardThemeData(
    color: Color(0xFF1E293B),
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
    margin: EdgeInsets.all(16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: const Color(0xFF42A5F5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF42A5F5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      side: const BorderSide(color: Color(0xFF42A5F5)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
    displayMedium: TextStyle(color: Colors.white70, fontSize: 24, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
    bodyMedium: TextStyle(color: Colors.white70, fontSize: 14),
  ),
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
    secondary: const Color(0xFF42A5F5),
    surface: const Color(0xFF1E293B),
    onSurface: Colors.white,
    brightness: Brightness.dark,
  ),
);

// MOCK CLASSES FOR DEMONSTRATION
class DriverLoginScreen extends StatelessWidget {
  const DriverLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final authProvider = Provider.of<AuthProvider>(context);

    if (authProvider.user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DriverHomeScreen()),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Driver Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    // Call login method
                  }
                },
                child: const Text('Login'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationScreen(isDriver: true),
                    ),
                  );
                },
                child: const Text('Don\'t have an account? Register as Driver'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PassengerLoginScreen extends StatelessWidget {
  const PassengerLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passenger Login'),
      ),
      body: const Center(
        child: Text('Passenger Login Screen'),
      ),
    );
  }
}

class PassengerHomeScreen extends StatelessWidget {
  const PassengerHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passenger Home'),
      ),
      body: const Center(
        child: Text('Passenger Home Screen'),
      ),
    );
  }
}

class RegistrationScreen extends StatelessWidget {
  final bool isDriver;
  const RegistrationScreen({super.key, required this.isDriver});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isDriver ? 'Driver Registration' : 'Passenger Registration'),
      ),
      body: const Center(
        child: Text('Registration Screen'),
      ),
    );
  }
}

// NEW WIDGETS
class DriverMapScreen extends StatelessWidget {
  final String busNumber;
  final String route;
  const DriverMapScreen({super.key, required this.busNumber, required this.route});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tracking Bus $busNumber'),
      ),
      body: Center(
        child: Text('Driver Map Screen for Bus $busNumber on Route $route'),
      ),
    );
  }
}

// EXISTING WIDGET WITH FIXES
class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final busNumberController = TextEditingController();
    final routeController = TextEditingController();
    final _ = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // await authProvider.signOut();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Start Your Trip',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: busNumberController,
              decoration: const InputDecoration(
                labelText: 'Bus Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: routeController,
              decoration: const InputDecoration(
                labelText: 'Route',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (busNumberController.text.isNotEmpty && routeController.text.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DriverMapScreen(
                        busNumber: busNumberController.text,
                        route: routeController.text,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter bus number and route')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Start Trip', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

// MAIN ENTRY POINT
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => BusProvider()),
      ],
      child: MaterialApp(
        title: 'Bus Tracker',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Provider.of<AuthProvider>(context);

    // For a real app, this logic would check the user's login status from Firebase
    // if (authProvider.user == null) {
    return const RoleSelectionScreen();
    // } else {
    //   return authProvider.user!.email == 'driver@example.com'
    //       ? const DriverHomeScreen()
    //       : const PassengerHomeScreen();
    // }
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Select Your Role', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DriverLoginScreen()),
              ),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
              child: const Text('I am a Driver', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PassengerLoginScreen()),
              ),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
              child: const Text('I am a Passenger', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 30),
            const Text('OR'),
            const SizedBox(height: 30),
            OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Register as'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text('Driver'),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegistrationScreen(isDriver: true),
                              ),
                            );
                          },
                        ),
                        ListTile(
                          title: const Text('Passenger'),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegistrationScreen(isDriver: false),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
              child: const Text('Create New Account'),
            ),
          ],
        ),
      ),
    );
  }
}