import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_management_app_bloc/core/bloc/employee_bloc.dart';
import 'package:hr_management_app_bloc/core/repositories/user_repository.dart';
import 'package:hr_management_app_bloc/core/repositories/user_repository_impl.dart';
import 'package:hr_management_app_bloc/core/services/dio_client.dart';
import 'package:hr_management_app_bloc/core/routing/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<DioClient>(
          create: (_) => DioClient(),
        ),
        RepositoryProvider<UserRepository>(
          create: (context) => UserRepositoryImpl(
            dioClient: context.read<DioClient>(),
          ),
        ),
      ],
      child: BlocProvider(
        create: (context) => EmployeeBloc(
          userRepository: context.read<UserRepository>(),
        )..add(LoadEmployees()),
        child: MaterialApp.router(
          title: 'HR Management App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
