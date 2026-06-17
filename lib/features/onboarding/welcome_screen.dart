import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_asset_image.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_progress_dots.dart';

/// Welcome screen based on the Stitch design.
///
/// Features large Migo mascot illustration carousel, dots indicator,
/// title, subtitle, and two CTAs.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int _currentPage = 0;
  late final PageController _pageController;

  final List<_WelcomeSlide> _slides = const [
    _WelcomeSlide(
      assetPath: AppAssets.migoProgressCelebration,
      title: 'Bangga Sama Prosesmu',
      subtitle: 'Setiap kalori, langkah, dan latihan kecil tetap berarti.',
    ),
    _WelcomeSlide(
      assetPath: AppAssets.migoStartWorkout,
      title: 'Mulai Bergerak Bareng Migo',
      subtitle: 'Bangun kebiasaan sehat lewat olahraga ringan dan progres harian.',
    ),
    _WelcomeSlide(
      assetPath: AppAssets.migoTiredButProud,
      title: 'Capek Sedikit, Bangga Banyak',
      subtitle: 'Migo tahu proses sehat butuh usaha. Pelan-pelan, tetap jalan.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentPage];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.page,
          child: Column(
            children: [
              const SizedBox(height: 24),

              // ── Illustration area (PageView Carousel) ──
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: AppColors.softGreenGradient,
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemCount: _slides.length,
                      itemBuilder: (context, index) {
                        final item = _slides[index];
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                          child: AppAssetImage(
                            assetPath: item.assetPath,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ── Dots indicator ──
              AppProgressDots(
                total: _slides.length,
                current: _currentPage,
                activeColor: AppColors.primary,
                inactiveColor: AppColors.border,
              ),

              const SizedBox(height: 24),

              // ── Text content ──
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        slide.title,
                        key: ValueKey('title_$_currentPage'),
                        style: AppTextStyles.h1,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        slide.subtitle,
                        key: ValueKey('sub_$_currentPage'),
                        style: AppTextStyles.bodySmall.copyWith(
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Spacer(),

                    // ── CTA buttons ──
                    AppButton.primary(
                      text: 'Mulai Sekarang',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () => context.go('/onboarding'),
                    ),
                    const SizedBox(height: 12),
                    AppButton.secondary(
                      text: 'Masuk',
                      onPressed: () => context.go('/login'),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeSlide {
  final String assetPath;
  final String title;
  final String subtitle;

  const _WelcomeSlide({
    required this.assetPath,
    required this.title,
    required this.subtitle,
  });
}
