import  'package:flutter/material.dart';
import  '../logic/data_state/result.dart';

class DataStateBuilder<T> extends StatelessWidget {
  final Result<T> result;
  final Widget Function(T data) successBuilder;
  final Widget Function(String error) errorBuilder;
  final Widget Function()? loadingBuilder;

  const DataStateBuilder({
    super.key,
    required this.result,
    required this.successBuilder,
    required this.errorBuilder,
    this.loadingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return result.when(
      success: (data) => successBuilder(data),
      failure: (error) => errorBuilder(error),
    );
  }
}
