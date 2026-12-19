class Endpoints {
  static const String login = "/api/Auth/login";
  static const String signUp = "/api/Auth/register";
  static const String refreshToken = '/api/Auth/refresh';
  static const String forgetPassword = '/api/Auth/forgot-password';
  static const String resetPassword = '/api/Auth/reset-password';

  static const String profileData = '/api/Users/profile';
  static const String logout = '/api/Auth/logout';
  static const String profileImg = '/api/Users/profile/image';
  static const String categories = '/api/Categories';
  static const String campaigns = '/api/Campaigns';
  static const String inKindItems = '/api/InKindItems';
  static const String myItemDonations = '/api/InKindItems/user';
  static const String payment = '/api/Donations';
  static const String donations = '/api/Donations';

  static const String notifications = '/api/Notifications';
  static const String unreadCount = '/api/Notifications/unread-count';
  static const String markAllNotificationsAsRead = '/api/Notifications/read-all';
  static const String unregisterToken = '/api/Notifications/unregister-token';
  static const String registerToken = '/api/Notifications/register-token';

}
