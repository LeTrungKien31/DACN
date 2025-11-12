// lib/services/auth_service.dart
import 'package:dio/dio.dart';
import '../core/dio_client.dart';
import '../core/token_storage.dart';

class AuthService {
  final DioClient _client;
  final TokenStorage _storage;
  Dio get _dio => _client.dio;

  AuthService(this._client, this._storage);

  Future<void> register({
    required String fullname,
    required String email,
    required String password,
  }) async {
    final r = await _dio.post(
      '/auth/register',
      data: {'fullname': fullname, 'email': email, 'password': password},
    );
    if (r.statusCode != 200 && r.statusCode != 201) {
      throw Exception('Đăng ký lỗi ${r.statusCode}: ${r.data}');
    }
  }

  Future<void> login({required String email, required String password}) async {
    // (tùy chọn) dọn token cũ để tránh bị gắn sai
    await _storage.clear();

    final r = await _dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    if (r.statusCode != 200) {
      throw Exception('Đăng nhập lỗi ${r.statusCode}: ${r.data}');
    }
    final token = (r.data is Map) ? r.data['accessToken'] as String? : null;
    if (token == null || token.isEmpty) {
      throw Exception('Không nhận được accessToken');
    }
    await _storage.save(token);
  }

  Future<Map<String, dynamic>> me() async {
    final r = await _dio.get('/user/me');
    return Map<String, dynamic>.from(r.data);
  }

  Future<void> logout() => _storage.clear();
}
