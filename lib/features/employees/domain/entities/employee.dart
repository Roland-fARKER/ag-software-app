import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final double salary;
  final bool isActive;
  final String? departmentId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.salary,
    required this.isActive,
    this.departmentId,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    salary,
    isActive,
    departmentId,
    createdAt,
    updatedAt,
  ];
}
