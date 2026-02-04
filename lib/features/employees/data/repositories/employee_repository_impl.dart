import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_remote_data_source.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDataSource remoteDataSource;

  EmployeeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Employee>> getEmployees() async {
    return await remoteDataSource.getEmployees();
  }

  @override
  Future<Employee> createEmployee({
    required String firstName,
    required String lastName,
    required String email,
    required double salary,
    String? departmentId,
  }) async {
    final data = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'salary': salary,
      'departmentId': departmentId,
    };
    return await remoteDataSource.createEmployee(data);
  }

  @override
  Future<Employee> updateEmployee(Employee employee) async {
    final data = {
      'firstName': employee.firstName,
      'lastName': employee.lastName,
      'email': employee.email,
      'salary': employee.salary,
      'isActive': employee.isActive,
      'departmentId': employee.departmentId,
    };
    return await remoteDataSource.updateEmployee(employee.id, data);
  }

  @override
  Future<void> deleteEmployee(String id) async {
    await remoteDataSource.deleteEmployee(id);
  }
}
