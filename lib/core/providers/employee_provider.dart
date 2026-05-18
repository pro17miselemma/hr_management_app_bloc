import 'package:flutter/foundation.dart';
import 'package:hr_management_app_bloc/core/models/employee_model.dart';
import 'package:hr_management_app_bloc/core/repositories/user_repository.dart';

class EmployeeProvider with ChangeNotifier {
  final UserRepository userRepository;
  List<Employee> _employees = [];
  bool _isLoading = false;
  String? _error;
  bool _initialized = false;

  EmployeeProvider(this.userRepository);

  List<Employee> get employees => _employees;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get initialized => _initialized;

  Future<void> fetchEmployees() async {
    if (_isLoading) return;
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _employees = await userRepository.getEmployees();
      _error = null;
      _initialized = true;
    } catch (e) {
      _error = e.toString();
      debugPrint('Error fetching employees: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
