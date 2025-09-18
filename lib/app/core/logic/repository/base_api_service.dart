import  'package:dio/dio.dart';
import  '../../utils/size_utils.dart';
import  '../data_state/result.dart';

abstract class BaseApiService {
  Future<Result<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  });

  Future<Result<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  });

  Future<Result<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  });

  Future<Result<T>> delete<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  });
}

class BaseApiServiceImpl implements BaseApiService {
  late final Dio _dio;

  BaseApiServiceImpl() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  @override
  Future<Result<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final data = fromJson != null ? fromJson(response.data) : response.data as T;
        return Success(data);
      } else {
        return const Failure('Request failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = fromJson != null ? fromJson(response.data) : response.data as T;
        return Success(result);
      } else {
        return const Failure('Request failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final result = fromJson != null ? fromJson(response.data) : response.data as T;
        return Success(result);
      } else {
        return const Failure('Request failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<T>> delete<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final result = fromJson != null ? fromJson(response.data) : response.data as T;
        return Success(result);
      } else {
        return const Failure('Request failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }
}
