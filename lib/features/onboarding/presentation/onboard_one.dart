import 'package:einfarht/core/themes/app_colors.dart';
import 'package:einfarht/core/themes/app_typography.dart';
import 'package:einfarht/features/onboarding/presentation/onboard_two.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardOne extends StatelessWidget {
  const OnboardOne({super.key});

  void confirmdriver(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => const OnboardTwo()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 10.0,
              ),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Skip',
                  style: AppTypography.subHeadLg,
                ),
              ),
              const SizedBox(
                height: 70.5,
              ),
              SvgPicture.asset('assets/svgs/Anywhere_you_are.svg'),
              const SizedBox(
                height: 44.0,
              ),
              Text(
                'Anywhere you are',
                style: AppTypography.titleMd
                    .copyWith(color: AppColors.contentPrimary),
              ),
              const SizedBox(
                height: 12.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 46.0),
                child: Text(
                  'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
                  textAlign: TextAlign.center,
                  style: AppTypography.subHeadSm
                      .copyWith(color: AppColors.gray400),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 92.0),
                child: Image.asset('assets/slide1.png'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
