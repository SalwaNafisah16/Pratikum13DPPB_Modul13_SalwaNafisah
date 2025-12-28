import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  late Dio dio;

  DioClient({
    required String baseUrl,
    String? token,
  }) {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );

    dio = Dio(options);

    dio.interceptors.addAll([
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: true,
      ),
      InterceptorsWrapper(
        onError: (DioException error, handler) {
          return handler.next(_mapError(error));
        },
      ),
    ]);
  }

  DioException _mapError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return DioException(
        requestOptions: error.requestOptions,
        error: 'Timeout, cek koneksi internet',
      );
    }

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.unknown) {
      return DioException(
        requestOptions: error.requestOptions,
        error: 'Tidak ada koneksi internet',
      );
    }

    if (error.response != null) {
      final status = error.response?.statusCode;
      final message =
          error.response?.data['message'] ?? 'Terjadi kesalahan';

      return DioException(
        requestOptions: error.requestOptions,
        response: error.response,
        error: '[$status] $message',
      );
    }

    return error;
  }

  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    return await dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.post(path,
        data: data, queryParameters: queryParameters);
  }

  Future<Response> put(String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.put(path,
        data: data, queryParameters: queryParameters);
  }

  Future<Response> delete(String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.delete(path,
        data: data, queryParameters: queryParameters);
  }

  void updateToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearToken() {
    dio.options.headers.remove('Authorization');
  }
}
