import 'package:go_router/go_router.dart';
import 'package:hr_management_app_bloc/features/presentation/employees_list_screen.dart';
import 'package:hr_management_app_bloc/features/presentation/add_edit_employee_screen.dart';
import 'package:hr_management_app_bloc/core/models/employee_model.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: 'employees',
      path: '/',
      builder: (context, state) => const EmployeesListScreen(),
      routes: [
        GoRoute(
          name: 'addEmployee',
          path: 'add',
          builder: (context, state) => const AddEditEmployeeScreen(),
        ),
        GoRoute(
          name: 'editEmployee',
          path: 'edit/:id',
          builder: (context, state) {
            final employee = state.extra as Employee;
            return AddEditEmployeeScreen(employee: employee);
          },
        ),
      ],
    ),
  ],
);
