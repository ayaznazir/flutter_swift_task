import 'package:flutter_riverpod/flutter_riverpod.dart';

class DataState<T> {
  final T? data;
  final String? error;
  final bool isLoading;

  DataState._({
    this.data,
    this.error,
    required this.isLoading,
  });

  factory DataState.idle() => DataState._(isLoading: false);
  
  factory DataState.loading() => DataState._(isLoading: true);
  
  factory DataState.onData(T data) => DataState._(
    data: data,
    isLoading: false,
  );
  
  factory DataState.onError(String error) => DataState._(
    error: error,
    isLoading: false,
  );

  bool get hasData => data != null;
  bool get hasError => error != null;
  bool get isIdle => !isLoading && !hasData && !hasError;

  DataState<R> map<R>(R Function(T? data) mapper) {
    return DataState._(
      data: hasData ? mapper(data) : null,
      error: error,
      isLoading: isLoading,
    );
  }
}
