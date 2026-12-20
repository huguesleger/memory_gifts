import 'package:flutter/material.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/error/error_view.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key, required this.failure, required this.onRetry});

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet50,
    body: ErrorView(failure: failure, onRetry: onRetry),
  );
}
