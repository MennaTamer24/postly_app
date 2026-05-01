import 'package:dio/dio.dart';

class DioClient {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: 'https://dummyjson.com/',
            headers: {"Content-Type": "application/json"},
          ),
        )
        ..interceptors.add(
          LogInterceptor(
            request: true,
            requestBody: true,
            responseBody: true,
            error: true,
          ),
        );
}
