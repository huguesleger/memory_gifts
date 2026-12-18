import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';

sealed class SetupHeaderMode {
  const SetupHeaderMode();
}

final class SetupHeaderSkip extends SetupHeaderMode {
  const SetupHeaderSkip({required this.label, required this.onSkip});

  final String label;
  final Option<VoidCallback> onSkip;
}

final class SetupHeaderBack extends SetupHeaderMode {
  const SetupHeaderBack();
}
