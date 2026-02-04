import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

class UpdateEmployeeUseCase {
  final EmployeeRepository repository;

  UpdateEmployeeUseCase(this.repository);

  Future<Employee> call(Employee employee) {
    return repository.updateEmployee(employee);
  }
}
