class AppConstants {
  AppConstants._();

  static const String appName = 'Night Millionaire';
  static const String apiBaseUrl = 'https://api.nightmillionaire.com/api/v1';
  static const String webSocketUrl = 'wss://api.nightmillionaire.com/ws/live-game/';
  
  static const int connectTimeout = 30000; // ms
  static const int receiveTimeout = 30000; // ms
}
