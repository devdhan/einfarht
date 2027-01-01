import 'package:einfarht/core/routes/routes_names.dart';
import 'package:einfarht/features/onboarding/presentation/onboard_one.dart';
import 'package:einfarht/features/onboarding/presentation/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  AppRoutes._();

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: RoutesNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutesNames.onboardOne,
        builder: (context, state) => const OnboardOne(),
      ),
    ],
  );
}
