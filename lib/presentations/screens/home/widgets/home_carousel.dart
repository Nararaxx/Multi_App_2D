import 'dart:async';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/banner_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeCarousel extends StatefulWidget {
  final List<BannerItem> banners;
  final bool isLoading;

  const HomeCarousel({
    super.key,
    required this.banners,
    required this.isLoading,
  });

  @override
  State<HomeCarousel> createState() => _HomeCarouselState();
}

class _HomeCarouselState extends State<HomeCarousel> {
  static const int _infiniteAdjustment = 10000;
  late PageController _pageController;
  late int _currentPage;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.banners.length > 1 ? _infiniteAdjustment : 0;

    _pageController = PageController(
      initialPage: _currentPage,
      viewportFraction: 1.0,
    );

    if (widget.banners.length > 1) {
      _startTimer();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 8), (Timer timer) {
      if (_pageController.hasClients &&
          !widget.isLoading &&
          widget.banners.length > 1) {
        _currentPage++;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading && widget.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    final int bannerCount = widget.isLoading ? 1 : widget.banners.length;
    final bool canScroll = !widget.isLoading && bannerCount > 1;

    return Skeletonizer(
      enabled: widget.isLoading,
      child: Column(
        children: [
          SizedBox(
            height: 150,
            child: PageView.builder(
              physics: canScroll
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              controller: _pageController,
              onPageChanged: (int index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: bannerCount > 1 ? null : 1,
              itemBuilder: (context, index) {
                final int realIndex = index % bannerCount;

                if (widget.isLoading) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  );
                }

                final carouselItem = widget.banners[realIndex];

                return GestureDetector(
                  onTap: () {
                    if (carouselItem.link.isNotEmpty) {
                      final encodedUrl = Uri.encodeComponent(carouselItem.link);
                      context.push('/webview?url=$encodedUrl');
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: RenderImage(imageUrl: carouselItem.imgUrl),
                    ),
                  ),
                );
              },
            ),
          ),
          if (bannerCount > 1) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(bannerCount, (index) {
                final int activeIndex = _currentPage % bannerCount;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  width: activeIndex == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: activeIndex == index
                        ? AppColors.primary
                        : Colors.black.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}
