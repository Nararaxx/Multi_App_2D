import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class BrandLogoCircle extends StatelessWidget {
  final double size;

  const BrandLogoCircle({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: ClipOval(
        child: Image.asset(
          'assets/images/logo_bg.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            width: size,
            height: size,
            color: AppColors.secondaryContainer,
            child: PhosphorIcon(
              PhosphorIcons.layout(),
              size: size / 2,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
