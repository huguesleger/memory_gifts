import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button_variant.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/loader/loading_screen.dart';

class AppButton extends StatelessWidget {
  const AppButton._({
    required this.variant,
    required this.label,
    required this.onPressed,
    this.icon = const None(),
    this.trailing = const None(),
    this.isLoading = false,
    this.isExpanded = true,
    this.isCompact = false,
  });

  factory AppButton.primary({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isLoading = false,
    bool isExpanded = true,
  }) => AppButton._(
    variant: const AppButtonPrimary(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isLoading: isLoading,
    isExpanded: isExpanded,
  );

  factory AppButton.danger({
    required String label,
    required Option<VoidCallback> onPressed,
    bool isLoading = false,
  }) => AppButton._(
    variant: const AppButtonDanger(),
    label: label,
    onPressed: onPressed,
    isLoading: isLoading,
  );

  factory AppButton.tonal({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isExpanded = true,
  }) => AppButton._(
    variant: const AppButtonTonal(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isExpanded: isExpanded,
  );

  factory AppButton.outlineDanger({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isLoading = false,
  }) => AppButton._(
    variant: const AppButtonOutlineDanger(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isLoading: isLoading,
  );

  factory AppButton.outline({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isExpanded = true,
  }) => AppButton._(
    variant: const AppButtonOutline(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isExpanded: isExpanded,
  );

  factory AppButton.outlineAccent({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isCompact = true,
  }) => AppButton._(
    variant: const AppButtonOutlineAccent(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isExpanded: !isCompact,
    isCompact: isCompact,
  );

  factory AppButton.light({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    Option<Widget> trailing = const None(),
    bool isExpanded = true,
    bool isCompact = false,
  }) => AppButton._(
    variant: const AppButtonLight(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    trailing: trailing,
    isExpanded: isExpanded,
    isCompact: isCompact,
  );

  factory AppButton.outlineLight({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonOutlineLight(),
    label: label,
    onPressed: onPressed,
  );

  factory AppButton.ghost({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonGhost(),
    label: label,
    onPressed: onPressed,
  );

  factory AppButton.linkLight({
    required String label,
    required Option<VoidCallback> onPressed,
  }) => AppButton._(
    variant: const AppButtonLinkLight(),
    label: label,
    onPressed: onPressed,
  );

  factory AppButton.ghostLight({
    required String label,
    required Option<VoidCallback> onPressed,
    Option<Widget> icon = const None(),
    bool isExpanded = true,
  }) => AppButton._(
    variant: const AppButtonGhostLight(),
    label: label,
    onPressed: onPressed,
    icon: icon,
    isExpanded: isExpanded,
  );

  final AppButtonVariant variant;
  final String label;
  final Option<VoidCallback> onPressed;
  final Option<Widget> icon;
  final Option<Widget> trailing;
  final bool isLoading;
  final bool isExpanded;
  final bool isCompact;

  @override
  Widget build(BuildContext context) => LoadingScreen(
    isActive: isLoading,
    child: SizedBox(
      width: isExpanded ? double.infinity : null,
      child: FilledButton(
        style: switch ((isExpanded, isCompact)) {
          (_, true) => variant.style.copyWith(
            minimumSize: const WidgetStatePropertyAll(Size(0, 48)),
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: AppSpacing.m - 2),
            ),
            textStyle: WidgetStatePropertyAll(
              AppTypo.button.copyWith(fontSize: 15),
            ),
          ),
          (true, false) => variant.style,
          (false, false) => variant.style.copyWith(
            minimumSize: const WidgetStatePropertyAll(Size(0, 52)),
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: AppSpacing.l - 4),
            ),
          ),
        },
        onPressed: isLoading ? () {} : onPressed.toNullable(),
        child: _content,
      ),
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
