import 'package:einfarht/core/routes/routes_names.dart';
import 'package:einfarht/core/themes/app_colors.dart';
import 'package:einfarht/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  static const _pages = [
    (image: 'assets/svgs/Anywhere_you_are.svg', title: 'Anywhere you are'),
    (image: 'assets/svgs/At_anytime.svg', title: 'At anytime'),
    (image: 'assets/svgs/book_your_car.svg', title: 'Book your car'),
  ];

  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  void _goTo(int page) => _controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );

  void _next() {
    if (!_isLast) return _goTo(_index + 1);
    context.go(RoutesNames.welcomeScreen);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => _goTo(_pages.length - 1),
                  child: Text('Skip',
                      style: AppTypography.subHeadLg
                          .copyWith(color: AppColors.contentSecondary)),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => Column(
                  children: [
                    const SizedBox(height: 50),
                    SvgPicture.asset(_pages[i].image),
                    const SizedBox(height: 44),
                    Text(
                      _pages[i].title,
                      style: AppTypography.titleMd
                          .copyWith(color: AppColors.contentPrimary),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 56),
                      child: Text(
                        'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
                        textAlign: TextAlign.center,
                        style: AppTypography.subHeadSm
                            .copyWith(color: AppColors.gray400),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: _next,
              child: SizedBox.square(
                dimension: 86,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: (_index + 1) / _pages.length),
                      duration: const Duration(milliseconds: 350),
                      builder: (_, value, __) => CircularProgressIndicator(
                        value: value,
                        strokeWidth: 4,
                        color: AppColors.primary,
                        backgroundColor: AppColors.primary100,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(7),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: _isLast
                          ? Text('Go',
                              style: AppTypography.titleSm
                                  .copyWith(color: AppColors.contentTertiary))
                          : const Icon(
                              Icons.arrow_forward,
                              color: AppColors.contentTertiary,
                            ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 92),
          ],
        ),
      ),
    );
  }
}
