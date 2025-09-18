abstract class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get data => isSuccess ? (this as Success<T>).data : null;
  String? get error => isFailure ? (this as Failure<T>).error : null;

  R when<R>({
    required R Function(T data) success,
    required R Function(String error) failure,
  }) {
    if (isSuccess) {
      return success((this as Success<T>).data);
    } else {
      return failure((this as Failure<T>).error);
    }
  }
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  String toString() => 'Success(data: $data)';
}

class Failure<T> extends Result<T> {
  final String error;

  const Failure(this.error);

  @override
  String toString() => 'Failure(error: $error)';
}

extension ResultExtension<T> on Result<T> {
  Result<R> map<R>(R Function(T data) mapper) {
    return when(
      success: (data) => Success(mapper(data)),
      failure: (error) => Failure(error),
    );
  }

  Result<R> flatMap<R>(Result<R> Function(T data) mapper) {
    return when(
      success: (data) => mapper(data),
      failure: (error) => Failure(error),
    );
  }

  T? getOrNull() => data;

  T getOrElse(T Function() defaultValue) {
    return data ?? defaultValue();
  }

  T getOrThrow() {
    if (isSuccess) return data!;
    throw Exception('Unknown error');
  }
}
