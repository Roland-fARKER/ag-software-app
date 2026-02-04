import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/employee.dart';
import '../../domain/usecases/get_employees_usecase.dart';
import '../../domain/usecases/create_employee_usecase.dart';
import '../../domain/usecases/update_employee_usecase.dart';
import '../../domain/usecases/delete_employee_usecase.dart';

part 'employee_event.dart';
part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final GetEmployeesUseCase getEmployees;
  final CreateEmployeeUseCase createEmployee;
  final UpdateEmployeeUseCase updateEmployee;
  final DeleteEmployeeUseCase deleteEmployee;

  EmployeeBloc({
    required this.getEmployees,
    required this.createEmployee,
    required this.updateEmployee,
    required this.deleteEmployee,
  }) : super(EmployeeInitial()) {
    on<GetEmployees>(_onGetEmployees);
    on<CreateEmployee>(_onCreateEmployee);
    on<UpdateEmployee>(_onUpdateEmployee);
    on<DeleteEmployee>(_onDeleteEmployee);
  }

  Future<void> _onGetEmployees(
    GetEmployees event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(EmployeeLoading());
    try {
      final employees = await getEmployees();
      if (employees.isEmpty) {
        emit(EmployeeEmpty());
      } else {
        emit(EmployeeLoaded(employees));
      }
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  Future<void> _onCreateEmployee(
    CreateEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    // Ideally we should keep the current list and just append, or reload.
    // For simplicity, emit loading then reload everything.
    emit(EmployeeLoading());
    try {
      await createEmployee(
        CreateEmployeeParams(
          firstName: event.firstName,
          lastName: event.lastName,
          email: event.email,
          salary: event.salary,
          departmentId: event.departmentId,
        ),
      );
      add(GetEmployees());
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  Future<void> _onUpdateEmployee(
    UpdateEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(EmployeeLoading());
    try {
      await updateEmployee(event.employee);
      add(GetEmployees());
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  Future<void> _onDeleteEmployee(
    DeleteEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(EmployeeLoading());
    try {
      await deleteEmployee(event.id);
      add(GetEmployees());
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }
}
