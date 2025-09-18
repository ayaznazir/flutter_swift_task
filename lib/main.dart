import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_module.dart';

void main() {
  runApp(
    const ProviderScope(
      child: AppModule(),
    ),
  );
}
