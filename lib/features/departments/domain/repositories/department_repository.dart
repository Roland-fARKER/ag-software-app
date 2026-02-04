import '../entities/department.dart';

abstract class DepartmentRepository {
  Future<List<Department>> getDepartments();
  Future<Department> createDepartment(String name, String? description);
  Future<Department> updateDepartment(
    String id,
    String name,
    String? description,
  );
  Future<void> deleteDepartment(String id);
}
