import 'package:go_router/go_router.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/pages/signin_page.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/pages/signup_page.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/pages/otp_verification_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/signin',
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
    ],
  );
}
