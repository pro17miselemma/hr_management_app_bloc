import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hr_management_app_bloc/core/repositories/user_repository.dart';
import 'package:hr_management_app_bloc/core/models/employee_model.dart';

part 'employee_event.dart';
part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final UserRepository userRepository;

  EmployeeBloc({required this.userRepository}) : super(const EmployeeState()) {
    on<LoadEmployees>(_onLoadEmployees);
    on<RefreshEmployees>(_onRefreshEmployees);
    on<AddEmployee>(_onAddEmployee);
    on<UpdateEmployee>(_onUpdateEmployee);
    on<DeleteEmployee>(_onDeleteEmployee);
  }

  Future<void> _onLoadEmployees(
    LoadEmployees event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(status: EmployeeStatus.loading));
    try {
      final employees = await userRepository.getEmployees();
      emit(state.copyWith(status: EmployeeStatus.success, employees: employees));
    } catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onRefreshEmployees(
    RefreshEmployees event,
    Emitter<EmployeeState> emit,
  ) async {
    add(LoadEmployees());
  }

  Future<void> _onAddEmployee(
    AddEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(status: EmployeeStatus.loading));
    try {
      final newEmployee = await userRepository.createEmployee(event.employee);
      final updatedList = List<Employee>.from(state.employees)..add(newEmployee);
      emit(state.copyWith(status: EmployeeStatus.success, employees: updatedList));
    } catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateEmployee(
    UpdateEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(status: EmployeeStatus.loading));
    try {
      final updated = await userRepository.updateEmployee(event.employee);
      final updatedList = state.employees.map((e) {
        return e.id == updated.id ? updated : e;
      }).toList();
      emit(state.copyWith(status: EmployeeStatus.success, employees: updatedList));
    } catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onDeleteEmployee(
    DeleteEmployee event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(status: EmployeeStatus.loading));
    try {
      await userRepository.deleteEmployee(event.id);
      final updatedList = state.employees.where((e) => e.id != event.id).toList();
      emit(state.copyWith(status: EmployeeStatus.success, employees: updatedList));
    } catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
