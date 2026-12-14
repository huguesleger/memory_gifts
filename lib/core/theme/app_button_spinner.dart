import 'package:flutter/material.dart';

class AppButtonSpinner extends StatelessWidget {
  const AppButtonSpinner({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 20,
    child: CircularProgressIndicator(strokeWidth: 2.5, color: color),
  );
}
