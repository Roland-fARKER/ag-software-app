part of 'employee_bloc.dart';

abstract class EmployeeEvent extends Equatable {
  const EmployeeEvent();

  @override
  List<Object> get props => [];
}

class GetEmployees extends EmployeeEvent {}

class CreateEmployee extends EmployeeEvent {
  final String firstName;
  final String lastName;
  final String email;
  final double salary;
  final String? departmentId;

  const CreateEmployee({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.salary,
    this.departmentId,
  });

  @override
  List<Object> get props => [
    firstName,
    lastName,
    email,
    salary,
    if (departmentId != null) departmentId!,
  ];
}

class UpdateEmployee extends EmployeeEvent {
  final Employee employee;

  const UpdateEmployee(this.employee);

  @override
  List<Object> get props => [employee];
}

class DeleteEmployee extends EmployeeEvent {
  final String id;

  const DeleteEmployee(this.id);

  @override
  List<Object> get props => [id];
}
