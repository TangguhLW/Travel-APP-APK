import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/models/user_model.dart';
import '../../../core/network/dio_client.dart';

class AuthService {
  final _dio = DioClient().dio;
  final _client = DioClient();

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );

      if (response.data['success']) {
        final token = response.data['data']['token'];
        final user = UserModel.fromJson(response.data['data']['user']);
        
        await _client.saveToken(token);
        
        return {'success': true, 'user': user};
      }
      
      return {'success': false, 'message': response.data['message']};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.response?.data['message'] ?? 'Terjadi kesalahan'
      };
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      if (response.data['success']) {
        final token = response.data['data']['token'];
        final user = UserModel.fromJson(response.data['data']['user']);
        
        await _client.saveToken(token);
        
        return {'success': true, 'user': user};
      }
      
      return {'success': false, 'message': response.data['message']};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.response?.data['message'] ?? 'Terjadi kesalahan'
      };
    }
  }

  Future<UserModel?> getProfile() async {
    try {
      final response = await _dio.get(ApiConstants.profile);
      
      if (response.data['success']) {
        return UserModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> logout() async {
    await _client.clearToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await _client.getToken();
    return token != null;
  }
}
