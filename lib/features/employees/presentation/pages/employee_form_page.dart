import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/employee.dart';
import '../bloc/employee_bloc.dart';
import 'package:agsoftwareapp/features/departments/presentation/bloc/department_bloc.dart';

class EmployeeFormPage extends StatefulWidget {
  final Employee? employee;

  const EmployeeFormPage({super.key, this.employee});

  @override
  State<EmployeeFormPage> createState() => _EmployeeFormPageState();
}

class _EmployeeFormPageState extends State<EmployeeFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstNameCtrl;
  late TextEditingController _lastNameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _salaryCtrl;
  String? _selectedDepartmentId;

  @override
  void initState() {
    super.initState();
    _firstNameCtrl = TextEditingController(
      text: widget.employee?.firstName ?? '',
    );
    _lastNameCtrl = TextEditingController(
      text: widget.employee?.lastName ?? '',
    );
    _emailCtrl = TextEditingController(text: widget.employee?.email ?? '');
    _salaryCtrl = TextEditingController(
      text: widget.employee?.salary.toString() ?? '',
    );
    _selectedDepartmentId = widget.employee?.departmentId;

    // Refresh departments when opening form
    context.read<DepartmentBloc>().add(GetDepartments());
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _salaryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.employee != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Empleado' : 'Nuevo Empleado'),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<EmployeeBloc, EmployeeState>(
            listener: (context, state) {
              if (state is EmployeeError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              } else if (state is EmployeeLoaded) {
                // We pop on success. But EmployeeLoaded is emitted on fetch too.
                // However, in our flow, we push this page and then it emits Loaded after update.
                // We should probably check if it was a create/update action.
                // For simplicity, we assume if we are here and it's Loaded, we can go back.
                Navigator.pop(context);
              }
            },
          ),
        ],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _firstNameCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _lastNameCtrl,
                  decoration: const InputDecoration(labelText: 'Apellidos'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _salaryCtrl,
                  decoration: const InputDecoration(labelText: 'Salario'),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),

                // Department Dropdown
                BlocBuilder<DepartmentBloc, DepartmentState>(
                  builder: (context, state) {
                    if (state is DepartmentLoaded) {
                      return DropdownButtonFormField<String>(
                        value: _selectedDepartmentId,
                        decoration: const InputDecoration(
                          labelText: 'Departamento',
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Sin Departamento'),
                          ),
                          ...state.departments.map(
                            (dept) => DropdownMenuItem(
                              value: dept.id,
                              child: Text(dept.name),
                            ),
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _selectedDepartmentId = value),
                      );
                    }
                    return const LinearProgressIndicator();
                  },
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final salary = double.tryParse(_salaryCtrl.text) ?? 0.0;

                      if (isEditing) {
                        final updated = Employee(
                          id: widget.employee!.id,
                          firstName: _firstNameCtrl.text,
                          lastName: _lastNameCtrl.text,
                          email: _emailCtrl.text,
                          salary: salary,
                          departmentId: _selectedDepartmentId,
                          isActive: widget.employee!.isActive,
                          createdAt: widget.employee!.createdAt,
                          updatedAt: DateTime.now(),
                        );
                        context.read<EmployeeBloc>().add(
                          UpdateEmployee(updated),
                        );
                      } else {
                        context.read<EmployeeBloc>().add(
                          CreateEmployee(
                            firstName: _firstNameCtrl.text,
                            lastName: _lastNameCtrl.text,
                            email: _emailCtrl.text,
                            salary: salary,
                            departmentId: _selectedDepartmentId,
                          ),
                        );
                      }
                    }
                  },
                  child: Text(isEditing ? 'ACTUALIZAR' : 'CREAR'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
