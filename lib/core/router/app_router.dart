import 'package:boarding/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:boarding/features/auth/presentation/pages/forget_password_page.dart';
import 'package:boarding/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:boarding/features/auth/presentation/pages/reset_password_page.dart';
import 'package:boarding/features/auth/presentation/pages/signin_page.dart';
import 'package:boarding/features/auth/presentation/pages/signup_page.dart';
import 'package:boarding/features/home/home_page.dart';
import 'package:boarding/features/home/spash_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final userState = context.read<AppUserCubit>().state;
      final isLoggedIn = userState is AppUserLoggedIn;
      final currentPath = state.matchedLocation;

      // Don't redirect from splash page during initial load
      if (currentPath == '/splash') {
        return null;
      }

      // Auth pages that logged-in users shouldn't access
      final authPages = [
        '/signin',
        '/signup',
        '/verify-otp',
        '/forgot-password',
        '/reset-password',
      ];
      final isOnAuthPage = authPages.contains(currentPath);

      // If user is logged in and trying to access auth pages, redirect to home
      if (isLoggedIn && isOnAuthPage) {
        return '/home';
      }

      // If user is not logged in and trying to access protected pages, redirect to signin
      if (!isLoggedIn && !isOnAuthPage) {
        return '/signin';
      }

      // No redirect needed
      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/signin',
        name: 'signin',
        builder: (context, state) => const SigninPage(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/verify-otp',
        name: 'verify-otp',
        builder: (context, state) {
          final email = state.extra as String;
          return OTPVerificationPage(email: email);
        },
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password',
        builder:
            (context, state) => ResetPasswordPage(email: state.extra as String),
      ),
      // Home Route
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
    ],
  );
}
