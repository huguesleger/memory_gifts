import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button_spinner.dart';
import 'package:memory_gifts/core/theme/app_button_variant.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class AppButton extends StatelessWidget {
  const AppButton._({
    required this.variant,
    required this.label,
    required this.onPressed,
    this.icon = const None(),
    this.trailing = const None(),
    this.isLoading = false,
    this.isExpanded = true,
  });

  factory AppButton.primary({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isLoading = false,
  }) => AppButton._(
    variant: const AppButtonPrimary(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isLoading: isLoading,
  );

  factory AppButton.tonal({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonTonal(),
    label: label,
    onPressed: onPressed,
  );

  factory AppButton.outline({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
  }) => AppButton._(
    variant: const AppButtonOutline(),
    label: label,
    onPressed: onPressed,
    icon: icon,
  );

  factory AppButton.light({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> trailing = const None(),
    bool isExpanded = true,
  }) => AppButton._(
    variant: const AppButtonLight(),
    label: label,
    onPressed: onPressed,
    trailing: trailing,
    isExpanded: isExpanded,
  );

  factory AppButton.outlineLight({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonOutlineLight(),
    label: label,
    onPressed: onPressed,
  );

  factory AppButton.ghostLight({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonGhostLight(),
    label: label,
    onPressed: onPressed,
  );

  final AppButtonVariant variant;
  final String label;
  final Option<VoidCallback> onPressed;
  final Option<Widget> icon;
  final Option<Widget> trailing;
  final bool isLoading;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: isExpanded ? double.infinity : null,
    child: FilledButton(
      style: isExpanded
          ? variant.style
          : variant.style.copyWith(
              minimumSize: const WidgetStatePropertyAll(Size(0, 52)),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: AppSpacing.l - 4),
              ),
            ),
      onPressed: isLoading ? () {} : onPressed.toNullable(),
      child: isLoading ? AppButtonSpinner(color: variant.foreground) : _content,
    ),
  );

  Widget get _content => trailing.match(
    () => _leading,
    (trailing) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: Text(label)),
        const SizedBox(width: AppSpacing.s + 2),
        trailing,
      ],
    ),
  );

  Widget get _leading => icon.match(
    () => Text(label),
    (icon) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: AppSpacing.s + 4),
        Flexible(child: Text(label)),
      ],
    ),
  );
}
