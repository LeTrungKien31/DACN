import 'package:dio/dio.dart';
import '../../core/dio_client.dart';

class AuthService {
  final Dio _dio = DioClient.i();

  /// Lấy thông tin user hiện tại để chào tên
  Future<Map<String, dynamic>> me() async {
    final res = await _dio.get('/user/me');
    return Map<String, dynamic>.from(res.data);
  }
}
