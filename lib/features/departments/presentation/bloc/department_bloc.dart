import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/department.dart';
import '../../domain/repositories/department_repository.dart';

// Events
abstract class DepartmentEvent extends Equatable {
  const DepartmentEvent();
  @override
  List<Object> get props => [];
}

class GetDepartments extends DepartmentEvent {}

class CreateDepartment extends DepartmentEvent {
  final String name;
  final String? description;
  const CreateDepartment({required this.name, this.description});
  @override
  List<Object> get props => [name, if (description != null) description!];
}

class DeleteDepartment extends DepartmentEvent {
  final String id;
  const DeleteDepartment(this.id);
  @override
  List<Object> get props => [id];
}

// States
abstract class DepartmentState extends Equatable {
  const DepartmentState();
  @override
  List<Object> get props => [];
}

class DepartmentInitial extends DepartmentState {}

class DepartmentLoading extends DepartmentState {}

class DepartmentLoaded extends DepartmentState {
  final List<Department> departments;
  const DepartmentLoaded(this.departments);
  @override
  List<Object> get props => [departments];
}

class DepartmentError extends DepartmentState {
  final String message;
  const DepartmentError(this.message);
  @override
  List<Object> get props => [message];
}

// BLoC
class DepartmentBloc extends Bloc<DepartmentEvent, DepartmentState> {
  final DepartmentRepository repository;

  DepartmentBloc({required this.repository}) : super(DepartmentInitial()) {
    on<GetDepartments>((event, emit) async {
      emit(DepartmentLoading());
      try {
        final departments = await repository.getDepartments();
        emit(DepartmentLoaded(departments));
      } catch (e) {
        emit(DepartmentError(e.toString()));
      }
    });

    on<CreateDepartment>((event, emit) async {
      emit(DepartmentLoading());
      try {
        await repository.createDepartment(event.name, event.description);
        add(GetDepartments());
      } catch (e) {
        emit(DepartmentError(e.toString()));
      }
    });

    on<DeleteDepartment>((event, emit) async {
      emit(DepartmentLoading());
      try {
        await repository.deleteDepartment(event.id);
        add(GetDepartments());
      } catch (e) {
        emit(DepartmentError(e.toString()));
      }
    });
  }
}
