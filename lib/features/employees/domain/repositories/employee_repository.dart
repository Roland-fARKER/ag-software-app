import '../entities/employee.dart';

abstract class EmployeeRepository {
  Future<List<Employee>> getEmployees();

  Future<Employee> createEmployee({
    required String firstName,
    required String lastName,
    required String email,
    required double salary,
    String? departmentId,
  });

  Future<Employee> updateEmployee(Employee employee);

  Future<void> deleteEmployee(String id);
}
