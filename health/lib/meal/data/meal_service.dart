import '../../core/dio_client.dart';

class MealService {
  final _dio = DioClient.i();

  Future<void> add({required int foodId, required double servings}) async {
    await _dio.post('/meal', data: {'foodId': foodId, 'servings': servings});
  }

  Future<int> todayKcal() async {
    final res = await _dio.get('/meal/today/total');
    return (res.data['totalKcal'] as num).toInt();
  }

  Future<List<Map<String, dynamic>>> listFoods() async {
    final r = await _dio.get('/foods');
    return (r.data as List).cast<Map<String, dynamic>>();
  }
}
