import 'package:agsoftwareapp/features/departments/domain/entities/department.dart';
import 'package:agsoftwareapp/features/departments/domain/repositories/department_repository.dart';
import '../datasources/department_remote_data_source.dart';

class DepartmentRepositoryImpl implements DepartmentRepository {
  final DepartmentRemoteDataSource remoteDataSource;

  DepartmentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Department>> getDepartments() async {
    final models = await remoteDataSource.getDepartments();
    // Explicitly cast to List<Department> to avoid covariance issues
    return models;
  }

  @override
  Future<Department> createDepartment(String name, String? description) async {
    return await remoteDataSource.createDepartment({
      'name': name,
      'description': description,
    });
  }

  @override
  Future<Department> updateDepartment(
    String id,
    String name,
    String? description,
  ) async {
    return await remoteDataSource.updateDepartment(id, {
      'name': name,
      'description': description,
    });
  }

  @override
  Future<void> deleteDepartment(String id) async {
    await remoteDataSource.deleteDepartment(id);
  }
}
