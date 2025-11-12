import 'package:dio/dio.dart';
import 'env.dart'; import 'token_storage.dart';

class DioClient {
  final Dio dio; final TokenStorage storage;
  DioClient(this.storage): dio = Dio(BaseOptions(baseUrl: Env.apiBaseUrl)) {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (opt, handler) async {
        final t = await storage.load();
        if (t!=null && t.isNotEmpty) opt.headers['Authorization']='Bearer $t';
        handler.next(opt);
      },
    ));
  }

  static i() {}
}
