import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/models/destination_model.dart';
import '../../../core/network/dio_client.dart';

class DestinationService {
  final _dio = DioClient().dio;

  Future<List<DestinationModel>> getDestinations(Map<String, dynamic> params) async {
    try {
      final response = await _dio.get(
        ApiConstants.destinations,
        queryParameters: params,
      );

      if (response.data['success']) {
        final List data = response.data['data'];
        return data.map((json) => DestinationModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<DestinationModel?> getDestinationById(int id) async {
    try {
      final response = await _dio.get(ApiConstants.destinationById(id));

      if (response.data['success']) {
        return DestinationModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
