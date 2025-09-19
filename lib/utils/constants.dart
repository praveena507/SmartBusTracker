class AppConstants {
  static const String appName = 'Bus Tracker';
  static const String appVersion = '1.0.0';
  
  // Firebase collections
  static const String busesCollection = 'buses';
  static const String usersCollection = 'users';
  static const String tripsCollection = 'trips';
  
  // Default values
  static const double defaultLatitude = 12.9716;
  static const double defaultLongitude = 77.5946;
  
  // Storage keys
  static const String authKey = 'user_auth';
  static const String themeKey = 'app_theme';
  
  // API Keys (In production, use secure storage for these)
  static const String googleMapsApiKey = 'AIzaSyD1MLQNsgsOWQV9q9azZ-boqFTqbHyPWiI';
}