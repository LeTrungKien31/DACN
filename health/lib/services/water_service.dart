import '../core/dio_client.dart';

class WaterService {
  final DioClient c;
  WaterService(this.c);
  Future<void> add(int ml, DateTime at) async {
    await c.dio.post(
      '/api/v1/water/logs',
      data: {'amountMl': ml, 'loggedAt': at.toIso8601String()},
    );
  }
}
