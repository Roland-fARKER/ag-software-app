import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/user_model.dart';
import '../../domain/entities/user.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(String email, String password);
  Future<String> register(String name, String email, String password);
  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<String> login(String email, String password) async {
    try {
      final response = await dioClient.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return response.data['access_token'];
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthFailure('Invalid credentials');
      }
      throw ServerFailure(e.message ?? 'Server error');
    }
  }

  @override
  Future<String> register(String name, String email, String password) async {
    try {
      final response = await dioClient.dio.post(
        '/auth/register',
        data: {'name': name, 'email': email, 'password': password},
      );
      return response.data['access_token'];
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw const AuthFailure('Email already exists');
      }
      throw ServerFailure(e.message ?? 'Server error');
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dioClient.dio.get('/auth/me');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthFailure('Unauthenticated');
      }
      throw ServerFailure(e.message ?? 'Server error');
    }
  }
}
