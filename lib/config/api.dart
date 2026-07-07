class ApiConfig {
  static const String baseUrl = 'https://smart-waste-collector.up.railway.app/api/v1';

  // Auth
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String changePassword = '$baseUrl/auth/change-password';

  // Households
  static const String households = '$baseUrl/households';
  static const String myHousehold = '$baseUrl/households/my';
  
  // Pickups
  static const String pickups = '$baseUrl/pickups';
  static String pickupsByHousehold(int householdId) => '$baseUrl/pickups/household/$householdId';

  // Payments
  static const String payments = '$baseUrl/payments';
  
  // Notifications
  static const String notifications = '$baseUrl/notifications/my';
  
  // Complaints
  static const String complaints = '$baseUrl/complaints';

  // Plans
  static const String plans = '$baseUrl/plans';
}