class ApiConstants {
  // Base URL - Ganti dengan IP komputer Anda untuk testing di device
  // Untuk emulator Android gunakan: http://10.0.2.2:3000/api
  // Untuk device fisik gunakan: http://[IP_KOMPUTER]:3000/api (contoh: http://192.168.1.100:3000/api)
  // Untuk iOS simulator gunakan: http://localhost:3000/api
  static const String baseUrl = 'http://10.0.2.2:3000/api';
  
  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String profile = '/auth/profile';
  
  // Destination Endpoints
  static const String destinations = '/destinations';
  static String destinationById(int id) => '/destinations/$id';
  
  // Hotel Endpoints
  static const String hotels = '/hotels';
  static String hotelById(int id) => '/hotels/$id';
  static String hotelsByDestination(int destinationId) => '/hotels/destination/$destinationId';
  
  // Booking Endpoints
  static const String bookings = '/bookings';
  static String bookingById(int id) => '/bookings/$id';
  static String cancelBooking(int id) => '/bookings/$id/cancel';
  
  // Payment Endpoints
  static const String payments = '/payments';
  static String paymentByBooking(int bookingId) => '/payments/booking/$bookingId';
  static String updatePaymentStatus(int id) => '/payments/$id/status';
  
  // Review Endpoints
  static const String reviews = '/reviews';
  static String reviewsByDestination(int destinationId) => '/reviews/destination/$destinationId';
  
  // User Endpoints
  static const String updateProfile = '/users/profile';
  static const String changePassword = '/users/password';
  static const String wishlist = '/users/wishlist';
  static String removeWishlist(int destinationId) => '/users/wishlist/$destinationId';
}
