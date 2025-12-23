import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasource/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../network/dio/dio_builder.dart';
import '../network/service/api_service/api_service.dart';
import '../utils/constants.dart';

final sl = GetIt.instance;

Future<void> initDI() async {
  // ĐĂNG KÝ DIO
  // Sử dụng DioBuilder bạn đã viết ở bước trước
  sl.registerLazySingleton<Dio>(() => DioBuilder.build(Constants.apiDomain));

  //Đăng ký ApiService (nó cần Dio - lấy từ sl())
  sl.registerLazySingleton<ApiService>(() => ApiService(sl<Dio>()));

  //Đăng ký Remote Data Source (nó cần ApiService - lấy từ sl())
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl<ApiService>()),
  );

  // 4. Đăng ký Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );

  // 5. Đăng ký UseCase (nếu có)
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));

  // 6. Đăng ký Cubit (Dùng factory để mỗi lần gọi sl sẽ tạo mới 1 Cubit)
  sl.registerFactory(() => LoginCubit(sl<LoginUseCase>()));
}
