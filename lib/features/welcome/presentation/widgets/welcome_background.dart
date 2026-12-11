import 'package:flutter/material.dart';

class WelcomeBackground extends StatelessWidget {
  const WelcomeBackground({super.key, required this.child});

  final Widget child;

  static const Color _bubble = Color(0xFF774AEC);

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          Positioned(
            top: -120,
            right: -120,
            child: _circle(300),
          ),
          Positioned(
            left: -160,
            top: 360,
            child: _circle(400),
          ),
          Positioned.fill(child: child),
        ],
      );

  Widget _circle(double size) => Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: _bubble,
          shape: BoxShape.circle,
        ),
      );
}

