import 'dart:async';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class HomeCarousel extends StatefulWidget {
  const HomeCarousel({super.key});

  @override
  State<HomeCarousel> createState() => _HomeCarouselState();
}

class _HomeCarouselState extends State<HomeCarousel> {
  final List<String> imgList = [
    'https://images.unsplash.com/photo-1542051841857-5f90071e7989?q=80&w=1470&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?q=80&w=1471&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1517605817225-1a38c494d974?q=80&w=1470&auto=format&fit=crop',
  ];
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
    final int totalItems = imgList.length + 1; // 1 (abstract) + images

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
              if (realIndex == 0) return _buildAbstractSlide();

              final String imageUrl = imgList[realIndex - 1];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.network(imageUrl, fit: BoxFit.cover),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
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
      child: Stack(
        children: [
          Center(
            child: Text(
              "တူးဒီ မှကြိုဆိုပါတယ်",
              style: textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
