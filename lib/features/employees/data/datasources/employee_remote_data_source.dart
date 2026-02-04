import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/employee_model.dart';

abstract class EmployeeRemoteDataSource {
  Future<List<EmployeeModel>> getEmployees();
  Future<EmployeeModel> createEmployee(Map<String, dynamic> data);
  Future<EmployeeModel> updateEmployee(String id, Map<String, dynamic> data);
  Future<void> deleteEmployee(String id);
}

class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  final DioClient dioClient;

  EmployeeRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<EmployeeModel>> getEmployees() async {
    try {
      final response = await dioClient.dio.get('/employees');
      final List<dynamic> list = response.data;
      return list.map((e) => EmployeeModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<EmployeeModel> createEmployee(Map<String, dynamic> data) async {
    try {
      final response = await dioClient.dio.post('/employees', data: data);
      return EmployeeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<EmployeeModel> updateEmployee(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.dio.put('/employees/$id', data: data);
      return EmployeeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }

  @override
  Future<void> deleteEmployee(String id) async {
    try {
      await dioClient.dio.delete('/employees/$id');
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Unknown Error');
    }
  }
}
