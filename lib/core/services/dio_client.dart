import 'package:dio/dio.dart';
import 'package:hr_management_app_bloc/core/constants/api_endpoints.dart';

class DioClient {
  final Dio dio;

  DioClient() : dio = Dio(BaseOptions(
    baseUrl: ApiEndpoints.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  )) {
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }
}
