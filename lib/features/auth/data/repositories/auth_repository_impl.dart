import '../../../../core/utils/token_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<User> login(String email, String password) async {
    final token = await remoteDataSource.login(email, password);
    await tokenStorage.saveToken(token);
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<User> register(String name, String email, String password) async {
    final token = await remoteDataSource.register(name, email, password);
    await tokenStorage.saveToken(token);
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<User> getCurrentUser() async {
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<bool> isAuthenticated() async {
    return tokenStorage.hasToken;
  }

  @override
  Future<void> logout() async {
    await tokenStorage.clearToken();
  }
}
