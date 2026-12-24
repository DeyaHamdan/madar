import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/design_system/widgets/bottom_nav_scaffold.dart';
import '../features/auth/splash_screen.dart';
import '../features/auth/onboarding_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_personal_info_screen.dart';
import '../features/auth/register_contact_info_screen.dart';
import '../features/auth/verification_code_screen.dart';
import '../features/auth/create_password_screen.dart';
import '../features/auth/account_success_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/auth/reset_password_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/history/history_screen.dart';
import '../features/history/mission_status_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/profile/personal_info_screen.dart';
import '../features/profile/security_screen.dart';
import '../features/profile/support_screen.dart';
import '../features/profile/about_screen.dart';
import '../features/mission_request/mission_request_shell.dart';
import '../features/mission_request/drone_details_screen.dart';
import '../features/mission_request/confirm_request_screen.dart';
import '../features/mission_request/request_submitted_screen.dart';
import '../features/mission_tracking/tracking_screen.dart';
import '../features/dashboard/notifications_screen.dart';
import '../features/payments/payments_screen.dart';
import '../features/payments/payment_method_screen.dart';
import '../features/payments/payment_success_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/signup/personal',
        builder: (context, state) => const RegisterPersonalInfoScreen(),
      ),
      GoRoute(
        path: '/auth/signup/contact',
        builder: (context, state) => const RegisterContactInfoScreen(),
      ),
      GoRoute(
        path: '/auth/verification',
        builder: (context, state) {
          final nextRoute = state.uri.queryParameters['nextRoute'] ?? '/home';
          return VerificationCodeScreen(nextRoute: nextRoute);
        },
      ),
      GoRoute(
        path: '/auth/signup/password',
        builder: (context, state) => const CreatePasswordScreen(),
      ),
      GoRoute(
        path: '/auth/signup/success',
        builder: (context, state) => const AccountSuccessScreen(),
      ),
      GoRoute(
        path: '/auth/forgot_password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/auth/forgot_password/reset',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const BottomNavScaffold(
          child: DashboardScreen(),
        ),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/profile/personal-info',
        builder: (context, state) => const PersonalInfoScreen(),
      ),
      GoRoute(
        path: '/profile/security',
        builder: (context, state) => const SecurityScreen(),
      ),
      GoRoute(
        path: '/profile/support',
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: '/profile/about',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/request',
        builder: (context, state) => const MissionRequestShell(),
      ),
      GoRoute(
        path: '/request/drone-details',
        builder: (context, state) => const DroneDetailsScreen(),
      ),
      GoRoute(
        path: '/request/confirm',
        builder: (context, state) => const ConfirmRequestScreen(),
      ),
      GoRoute(
        path: '/request/submitted',
        builder: (context, state) => const RequestSubmittedScreen(),
      ),
      GoRoute(
        path: '/history/status/:missionId',
        builder: (context, state) {
          final missionId = state.pathParameters['missionId']!;
          return MissionStatusScreen(missionId: missionId);
        },
      ),
      GoRoute(
        path: '/tracking',
        builder: (context, state) => const TrackingScreen(missionId: '10425'),
      ),
      GoRoute(
        path: '/tracking/:missionId',
        builder: (context, state) {
          final missionId = state.pathParameters['missionId']!;
          return TrackingScreen(missionId: missionId);
        },
      ),
      GoRoute(
        path: '/payments/:missionId',
        builder: (context, state) {
          final missionId = state.pathParameters['missionId']!;
          return PaymentsScreen(missionId: missionId);
        },
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentMethodScreen(),
      ),
      GoRoute(
        path: '/payment/success',
        builder: (context, state) => const PaymentSuccessScreen(),
      ),
    ],
  );
});
