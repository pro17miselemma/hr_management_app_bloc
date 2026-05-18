import 'package:hr_management_app_bloc/core/repositories/user_repository.dart';
import 'package:hr_management_app_bloc/core/services/dio_client.dart';
import 'package:hr_management_app_bloc/core/models/employee_model.dart';
import 'package:hr_management_app_bloc/core/constants/api_endpoints.dart';
import 'package:dio/dio.dart';

class UserRepositoryImpl implements UserRepository {
  final DioClient dioClient;

  UserRepositoryImpl({required this.dioClient});

  @override
  Future<List<Employee>> getEmployees() async {
    final response = await dioClient.dio.get(ApiEndpoints.employeesUrl);
    final data = response.data is List
        ? response.data
        : response.data['data'] ?? response.data['users'] ?? [];
    return (data as List)
        .map((user) => Employee.fromJson(user as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Employee> getEmployee(int id) async {
    try {
      final response = await dioClient.dio.get('${ApiEndpoints.employeesUrl}/$id');
      return Employee.fromJson(response.data['data'] ?? response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load employee: ${e.message}');
    }
  }

  @override
  Future<Employee> createEmployee(Employee employee) async {
    try {
      final response = await dioClient.dio.post(
        ApiEndpoints.employeesUrl,
        data: employee.toJson(),
      );
      return Employee.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<Employee> updateEmployee(Employee employee) async {
    if (employee.id == null) throw Exception('Cannot update employee without id');
    try {
      final response = await dioClient.dio.put(
        '${ApiEndpoints.employeesUrl}/${employee.id}',
        data: employee.toJson(),
      );
      return Employee.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<void> deleteEmployee(int id) async {
    try {
      await dioClient.dio.delete('${ApiEndpoints.employeesUrl}/$id');
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Connection timeout. Please check your internet.';
    } else if (e.response != null) {
      return 'Server error: ${e.response?.statusCode}';
    } else {
      return 'Network error: ${e.message}';
    }
  }
}
