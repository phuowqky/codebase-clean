import 'package:dio/dio.dart';

import '../../storage/user_storage.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    //Tự động xóa query null/rỗng như logic bạn muốn
    options.queryParameters.removeWhere(
      (key, value) =>
          value == null || (value is String && value.trim().isEmpty),
    );

    // Inject Token
    final token = await UserStorage.getToken();
    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }
}
