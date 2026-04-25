import 'dart:ui';
import 'package:billion_mobile/core/storage/local_storage.dart';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool _isImageLoaded = false;

  @override
  void initState() {
    super.initState();
    _precacheImage();
  }

  // Image fully loaded ဖြစ်မဖြစ်ကို စစ်ဆေးတဲ့ function
  Future<void> _precacheImage() async {
    final image = const AssetImage('assets/images/onboarding_image.jpg');
    try {
      await precacheImage(image, context);
      if (mounted) {
        setState(() {
          _isImageLoaded = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isImageLoaded = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // --- 1. Background Image Section ---
          Positioned.fill(
            child: AnimatedOpacity(
              duration: 1000.ms,
              opacity: _isImageLoaded ? 1.0 : 0.0,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/onboarding_image.jpg',
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.black.withValues(alpha: 0.4),
                          Colors.black.withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (_isImageLoaded) ...[
            SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 24,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Main Title: Billion
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [AppColors.primaryLight, Colors.purpleAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: Text(
                          'BILLION',
                          textAlign: TextAlign.center,
                          style: textTheme.displayMedium?.copyWith(
                            letterSpacing: 3,
                            fontWeight: FontWeight.w900,
                            height: 1,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Subtitle: Japanese Language Academy
                      Text(
                        'JAPANESE LANGUAGE ACADEMY',
                        style: textTheme.labelMedium?.copyWith(
                          color: Colors.white,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Tagline with subtle gradient
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.9),
                            Colors.white.withValues(alpha: 0.6),
                          ],
                        ).createShader(bounds),
                        child: Text(
                          'Learn Smarter • Grow Faster',
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
                ),
              ),
            ),

            // --- 3. Glassmorphic Card ---
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 50),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .2),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "継続は力なり",
                              style: textTheme.labelSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ).animate().scale(delay: 200.ms),

                          const SizedBox(height: 24),

                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: textTheme.displayMedium?.copyWith(
                                color: Colors.white,
                                height: 1.3,
                                fontWeight: FontWeight.w300,
                              ),
                              children: const [
                                TextSpan(text: "Consistency is "),
                                TextSpan(
                                  text: "Power",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

                          const SizedBox(height: 16),

                          Text(
                            "\"The language you learn today is the bridge to your future self.\"\n夢を叶えるために。",
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.8),
                              height: 1.6,
                              fontStyle: FontStyle.italic,
                            ),
                          ).animate().fadeIn(delay: 600.ms),

                          const SizedBox(height: 35),

                          AppButton(
                            onPressed: () async {
                              await LocalStorage.setOnboardingComplete();
                              if (context.mounted) {
                                context.go('/home');
                              }
                            },
                            text: "Let's get started",
                            backgroundColor: AppColors.background,
                            foregroundColor: AppColors.primaryDark,
                          ).animate().fadeIn(delay: 800.ms),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          ],
        ],
      ),
    );
  }
}
