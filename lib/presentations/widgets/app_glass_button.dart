import 'dart:ui';
import 'package:flutter/material.dart';

class AppGlassButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double size;
  final double blur;
  final double opacity;

  const AppGlassButton({
    super.key,
    required this.child,
    this.onTap,
    this.size = 42,
    this.blur = 10,
    this.opacity = 30,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withAlpha(opacity.toInt()),
                border: Border.all(color: Colors.white.withAlpha(50)),
              ),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}