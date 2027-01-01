import 'package:einfarht/core/routes/routes_names.dart';
import 'package:einfarht/features/authentication/presentation/welcome_screen.dart';
import 'package:einfarht/features/onboarding/presentation/onboarding.dart';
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
        builder: (context, state) => const Onboarding(),
      ),
      GoRoute(
        path: RoutesNames.welcomeScreen,
        builder: (context, state) => const WelcomeScreen(),
      ),
    ],
  );
}
