import 'dart:developer';
import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.data is List<int>) {
      log("Binary data (${(response.data as List<int>).length} bytes)");
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log("API Error: ${err.requestOptions.path}");
    log("Status: ${err.response?.statusCode}");
    log("Message: ${err.message}");
    super.onError(err, handler);
  }
}
