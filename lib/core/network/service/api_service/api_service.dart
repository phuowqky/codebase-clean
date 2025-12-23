import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../features/auth/data/models/login_response.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  // Thay đổi ở đây: Bỏ tham số ParseErrorLogger
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @POST('/auth/login')
  Future<LoginResponse> login(@Body() Map<String, dynamic> body);
}
