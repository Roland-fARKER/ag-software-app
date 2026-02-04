import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

class CreateEmployeeParams {
  final String firstName;
  final String lastName;
  final String email;
  final double salary;
  final String? departmentId;

  CreateEmployeeParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.salary,
    this.departmentId,
  });
}

class CreateEmployeeUseCase {
  final EmployeeRepository repository;

  CreateEmployeeUseCase(this.repository);

  Future<Employee> call(CreateEmployeeParams params) {
    return repository.createEmployee(
      firstName: params.firstName,
      lastName: params.lastName,
      email: params.email,
      salary: params.salary,
      departmentId: params.departmentId,
    );
  }
}
