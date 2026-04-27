import 'package:flutter/material.dart';

class RenderImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final double borderRadius;
  final BoxFit fit;

  const RenderImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = 14.0,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return _buildErrorWidget();
    }

    final isNetwork = imageUrl.startsWith('http') || imageUrl.startsWith('https');

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: isNetwork
          ? Image.network(
              imageUrl,
              width: width,
              height: height,
              fit: fit,
              // Loading Handle လုပ်ခြင်း
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: width,
                  height: height,
                  color: Colors.grey[200],
                  child: const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                );
              },
              // Error Handle လုပ်ခြင်း
              errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
            )
          : Image.asset(
              imageUrl,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
            ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Icon(Icons.broken_image_rounded, color: Colors.grey[600]),
    );
  }
}