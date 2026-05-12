import 'dart:async';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/banner_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:flutter/material.dart';

class HomeCarousel extends StatefulWidget {
  final List<BannerItem> banners;
  const HomeCarousel({super.key, required this.banners});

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
    _currentPage = _infiniteAdjustment;
    _pageController = PageController(
      initialPage: _currentPage,
      viewportFraction: 1.0,
    );
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 8), (Timer timer) {
      if (_pageController.hasClients) {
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
    final int bannerCount = widget.banners.length;
    final int totalItems = bannerCount + 1;

    return Column(
      children: [
        SizedBox(
          height: 170,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (int index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              final int realIndex = index % totalItems;

              // ပထမဆုံး slide ကို Abstract အနေနဲ့ပြမယ်
              if (realIndex == 0) return _buildAbstractSlide();

              // ကျန်တာတွေကို API banner list ထဲက imageUrl နဲ့ပြမယ်
              final carouselItem = widget.banners[realIndex - 1];

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: RenderImage(imageUrl: carouselItem.imgUrl),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Indicator Dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(totalItems, (index) {
            final int activeIndex = _currentPage % totalItems;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: activeIndex == index
                    ? AppColors.primary
                    : Colors.grey.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildAbstractSlide() {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: AppColors.primary,
      ),
      child: Center(
        child: Text(
          "တူးဒီ မှကြိုဆိုပါတယ်",
          style: textTheme.headlineSmall?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
