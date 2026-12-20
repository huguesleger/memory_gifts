import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({
    super.key,
    this.isActive = true,
    this.child = const SizedBox.shrink(),
  });

  final bool isActive;
  final Widget child;

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final _controller = OverlayPortalController();

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(LoadingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() => WidgetsBinding.instance.addPostFrameCallback(
    (_) => mounted
        ? (widget.isActive ? _controller.show() : _controller.hide())
        : null,
  );

  @override
  Widget build(BuildContext context) => OverlayPortal(
    controller: _controller,
    overlayLocation: OverlayChildLocation.rootOverlay,
    overlayChildBuilder: (_) => const PopScope(
      canPop: false,
      child: SizedBox.expand(
        child: ColoredBox(
          color: AppColors.violet50,
          child: Center(child: AppLoader()),
        ),
      ),
    ),
    child: widget.child,
  );
}
