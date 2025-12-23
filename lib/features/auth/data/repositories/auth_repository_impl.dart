import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<LoginEntity> login(String email, String password) async {
    final res = await remote.login(email, password);
    final data = res.data!;

    return LoginEntity(
      token: data.token,
      userId: data.user.id,
      email: data.user.email,
      userName: data.user.userName,
      role: data.user.role,
    );
  }
}
