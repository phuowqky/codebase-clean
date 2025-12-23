import '../../../../core/network/service/api_response/api_response.dart';
import '../../../../core/network/service/api_service/api_service.dart';
import '../models/login_response.dart';

class AuthRemoteDataSource {
  final ApiService api;

  AuthRemoteDataSource(this.api);

  Future<ApiResponse<LoginResponse>> login(
    String email,
    String password,
  ) async {
    try {
      // 1. Gọi API lấy về dữ liệu LoginResponse
      final result = await api.login({'email': email, 'password': password});

      // 2. Khởi tạo trực tiếp bằng Constructor mặc định của ApiResponse
      return ApiResponse<LoginResponse>(
        success: true,
        message: "Login successful",
        data: result,
      );
    } catch (e) {
      // 3. Xử lý lỗi và trả về object ApiResponse với success = false
      return ApiResponse<LoginResponse>(
        success: false,
        message: e.toString(),
        data: null,
      );
    }
  }
}
