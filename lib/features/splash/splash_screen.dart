import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/services/local_storage_service.dart';

/// Splash screen — shows a premium full-screen GiziGo intro screen,
/// then auto-navigates based on user's auth/onboarding progress after 2.5 seconds.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _cardFade;
  late final Animation<double> _cardSlide;
  late final Animation<double> _mascotScale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _cardFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
    );

    _cardSlide = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _mascotScale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();

    // Auto-redirect to appropriate screen after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        final isLoggedIn = LocalStorageService.isLoggedIn();
        final hasCompletedOnboarding = LocalStorageService.hasCompletedOnboarding();
        final hasSelectedGoal = LocalStorageService.hasSelectedGoal();

        debugPrint('Startup route: isLoggedIn=$isLoggedIn, hasCompletedOnboarding=$hasCompletedOnboarding, hasSelectedGoal=$hasSelectedGoal');

        if (isLoggedIn && hasCompletedOnboarding) {
          context.go('/home');
        } else if (!hasCompletedOnboarding) {
          context.go('/welcome');
        } else if (hasCompletedOnboarding && !isLoggedIn) {
          context.go('/login');
        } else {
          context.go('/welcome');
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE8F5E9), // Soft Mint
              Color(0xFFF7FEE7), // Soft Lime Light
              Color(0xFFFFFDE7), // Soft Cream
            ],
          ),
        ),
        child: SafeArea(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _cardFade.value,
                child: Transform.translate(
                  offset: Offset(0, _cardSlide.value),
                  child: child,
                ),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 3),

                // Mascot image container inside white circular shape
                ScaleTransition(
                  scale: _mascotScale,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Image.asset(
                      AppAssets.migoWelcome,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // GiziGo text
                Text(
                  'GiziGo',
                  style: AppTextStyles.displayLarge.copyWith(
                    fontSize: 48,
                    color: AppColors.primary,
                    letterSpacing: -0.5,
                  ),
                ),

                const SizedBox(height: 16),

                // Subtitle
                Text(
                  'Evolusi Sehatmu Dimulai di Sini',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primaryDark.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.15,
                  ),
                ),

                const Spacer(flex: 4),

                // Subtle loading indicator at the bottom
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
