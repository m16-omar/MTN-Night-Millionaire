import 'package:go_router/go_router.dart';
import '../views/splash/splash_screen.dart';
import '../views/onboarding/onboarding_one.dart';
import '../views/onboarding/onboarding_two.dart';
import '../views/onboarding/onboarding_three.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/register_screen.dart';
import '../views/auth/otp_screen.dart';
import '../views/home/home_screen.dart';
import '../views/games/game_details_screen.dart';
import '../views/games/game_lobby_screen.dart';
import '../views/games/live_game_screen.dart';
import '../views/wallet/withdraw_screen.dart';
import '../views/wallet/transactions_screen.dart';
import '../views/rewards/reward_details_screen.dart';
import '../views/profile/edit_profile_screen.dart';
import '../views/profile/settings_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding1',
        builder: (context, state) => const OnboardingOneScreen(),
      ),
      GoRoute(
        path: '/onboarding2',
        builder: (context, state) => const OnboardingTwoScreen(),
      ),
      GoRoute(
        path: '/onboarding3',
        builder: (context, state) => const OnboardingThreeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/game-details',
        builder: (context, state) => GameDetailsScreen(gameId: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/game-lobby',
        builder: (context, state) => GameLobbyScreen(gameId: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/game-results',
        builder: (context, state) => GameLobbyScreen(gameId: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/live-game',
        builder: (context, state) => LiveGameScreen(gameId: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/withdraw',
        builder: (context, state) => const WithdrawScreen(),
      ),
      GoRoute(
        path: '/transactions',
        builder: (context, state) => const TransactionsScreen(),
      ),
      GoRoute(
        path: '/reward-details',
        builder: (context, state) => RewardDetailsScreen(rewardId: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
