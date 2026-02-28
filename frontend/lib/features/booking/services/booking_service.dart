import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/models/booking_model.dart';
import '../../../core/network/dio_client.dart';

class BookingService {
  final _dio = DioClient().dio;

  Future<Map<String, dynamic>> createBooking(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(ApiConstants.bookings, data: data);

      if (response.data['success']) {
        return {
          'success': true,
          'booking_id': response.data['data']['id'],
        };
      }
      return {'success': false, 'message': response.data['message']};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.response?.data['message'] ?? 'Terjadi kesalahan'
      };
    }
  }

  Future<List<BookingModel>> getUserBookings() async {
    try {
      final response = await _dio.get(ApiConstants.bookings);

      if (response.data['success']) {
        final List data = response.data['data'];
        return data.map((json) => BookingModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<BookingModel?> getBookingById(int id) async {
    try {
      final response = await _dio.get(ApiConstants.bookingById(id));

      if (response.data['success']) {
        return BookingModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> cancelBooking(int id) async {
    try {
      final response = await _dio.put(ApiConstants.cancelBooking(id));
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }
}
