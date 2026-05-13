import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/brand_logo_circle.dart';
import '../../../../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  String _version = "";

  bool _isAnimationDone = false;

  @override
  void initState() {
    super.initState();
    _initPackageInfo();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();

    // အနည်းဆုံး ၃ စက္ကန့်ပြည့်အောင်စောင့်မယ်
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _isAnimationDone = true);
        _handleNavigation(); // Timer ပြည့်ရင် စစ်မယ်
      }
    });
  }

  void _handleNavigation() {
    if (!_isAnimationDone) return;

    final authState = ref.read(authProvider);

    authState.whenOrNull(
      data: (state) {
        if (state.status == AuthStatus.authenticated) {
          context.go('/home');
        } else {
          context.go('/login');
        }
      },
      error: (error, stack) => context.go('/login'),
    );
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) setState(() => _version = info.version);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      if (_isAnimationDone) {
        _handleNavigation();
      }
    });

    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Column(
            children: [
              const Spacer(),
              const BrandLogoCircle(),
              const SizedBox(height: 32),
              Text(
                'BASE 2D3D KIT',
                style: theme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  wordSpacing: 1.6,
                  letterSpacing: 1.3,
                ),
              ),
              const SizedBox(height: 8),
              Text('Lorem ipsum is placeholder text', style: theme.bodyMedium),
              const SizedBox(height: 60),

              // Loading Indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 120),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    backgroundColor: AppColors.secondaryContainer,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                    minHeight: 6,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Version $_version',
                style: theme.labelSmall?.copyWith(
                  color: AppColors.textSecondary.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
