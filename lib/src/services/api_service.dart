import 'package:dio/dio.dart';

class ApiService {
  static const String API_BASE_URL =
      'https://0b8de8af753c.ngrok-free.app/api'; // << replace
  final Dio dio;

  ApiService._internal()
    : dio = Dio(
        BaseOptions(
          baseUrl: API_BASE_URL,
          connectTimeout: Duration(milliseconds: 10000),
          receiveTimeout: Duration(milliseconds: 10000),
        ),
      ) {
    // Add interceptors here (auth header injection)
  }

  static final ApiService _instance = ApiService._internal();
  static ApiService get instance => _instance;
}
