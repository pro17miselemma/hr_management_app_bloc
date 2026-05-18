import 'package:hr_management_app_bloc/core/models/employee_model.dart';

abstract class UserRepository {
  Future<List<Employee>> getEmployees();
  Future<Employee> getEmployee(int id);
  Future<Employee> createEmployee(Employee user);
  Future<Employee> updateEmployee(Employee user);
  Future<void> deleteEmployee(int id);
}
