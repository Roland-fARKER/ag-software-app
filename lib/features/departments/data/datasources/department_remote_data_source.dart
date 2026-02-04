import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/department_model.dart';

abstract class DepartmentRemoteDataSource {
  Future<List<DepartmentModel>> getDepartments();
  Future<DepartmentModel> createDepartment(Map<String, dynamic> data);
  Future<DepartmentModel> updateDepartment(
    String id,
    Map<String, dynamic> data,
  );
  Future<void> deleteDepartment(String id);
}

class DepartmentRemoteDataSourceImpl implements DepartmentRemoteDataSource {
  final DioClient dioClient;

  DepartmentRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<DepartmentModel>> getDepartments() async {
    try {
      final response = await dioClient.dio.get('/departments');
      final List<dynamic> list = response.data;
      return list.map((e) => DepartmentModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<DepartmentModel> createDepartment(Map<String, dynamic> data) async {
    try {
      final response = await dioClient.dio.post('/departments', data: data);
      return DepartmentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<DepartmentModel> updateDepartment(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.dio.put('/departments/$id', data: data);
      return DepartmentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<void> deleteDepartment(String id) async {
    try {
      await dioClient.dio.delete('/departments/$id');
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }
}
