import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/language_provider.dart';

/// 3-slide onboarding carousel shown once after the splash screen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _slides = [
    _Slide(
      image: 'assets/images/onboarding_market.png',
      titleKey: 'onb_title_1',
      bodyKey: 'onb_body_1',
      accent: AppColors.primary,
    ),
    _Slide(
      image: 'assets/images/onboarding_weather.png',
      titleKey: 'onb_title_2',
      bodyKey: 'onb_body_2',
      accent: Color(0xFF1976D2),
    ),
    _Slide(
      image: 'assets/images/onboarding_voice.png',
      titleKey: 'onb_title_3',
      bodyKey: 'onb_body_3',
      accent: AppColors.secondary,
    ),
  ];

  void _next(LanguageProvider lang) {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacementNamed('/login');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);
    final isLast = _currentPage == _slides.length - 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
            // ── Skip button ─────────────────────────────────
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 12, right: 20),
                child: TextButton(
                  onPressed: _goToLogin,
                  child: Text(
                    lang.t('skip'),
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              ),
            ),

            // ── Page view ────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _slides.length,
                itemBuilder: (context, i) =>
                    _SlideView(slide: _slides[i], lang: lang),
              ),
            ),

            // ── Page indicators ──────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _currentPage ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _currentPage
                        ? _slides[i].accent
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // ── Action button ────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _slides[_currentPage].accent,
                  ),
                  onPressed: () => _next(lang),
                  child: Text(
                    isLast ? lang.t('get_started') : lang.t('next'),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    ),
  ),
);
}
}

// ──────────────────────────────────────────────────────────────
//  Single slide layout
// ──────────────────────────────────────────────────────────────
class _SlideView extends StatelessWidget {
  final _Slide slide;
  final LanguageProvider lang;

  const _SlideView({required this.slide, required this.lang});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              color: slide.accent.withOpacity(0.08),
              borderRadius: BorderRadius.circular(32),
            ),
            padding: const EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                slide.image,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.image_outlined,
                  size: 80,
                  color: slide.accent.withOpacity(0.4),
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Title
          Text(
            lang.t(slide.titleKey),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),

          const SizedBox(height: 16),

          // Body
          Text(
            lang.t(slide.bodyKey),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
          ),
        ],
      ),
    );
  }
}

class _Slide {
  final String image;
  final String titleKey;
  final String bodyKey;
  final Color accent;

  const _Slide({
    required this.image,
    required this.titleKey,
    required this.bodyKey,
    required this.accent,
  });
}
