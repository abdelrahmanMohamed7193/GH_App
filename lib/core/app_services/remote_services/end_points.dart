class EndPoints {
  static const String baseUrl =
      'https://realestateapi202-001-site1.jtempurl.com/api/';
  static const String login = 'auth/login';
  static const String register = 'auth/register';
  static const String verifyEmail = 'auth/verify-email';
  static const String resendCode = 'auth/resend-code';
  static const String forgotPassword = 'auth/forgot-password';
  static const String resetPassword = 'auth/reset-password';
  static const String properties = 'properties';
  static const String propertiesAdmin = 'properties/admin';
  static const String propertiesCities = 'properties/cities';
  static const String cities = 'cities';
  static const String bookings = 'bookings';
  static const String myBookings = 'bookings/my-bookings';

  static const String favorites = 'favorites';
  static const String imageStorage =
      'https://realestateapi202-001-site1.jtempurl.com';
  static const String profile = 'profile';
  static const String companyFormation = 'companyformation';

  static String propertyImages(int propertyId) => 'properties/$propertyId/images';
}
