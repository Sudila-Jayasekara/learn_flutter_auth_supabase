import 'package:boarding/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:boarding/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    // Start auth check immediately
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());

    // Check if user is already logged in (in case of hot reload)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkInitialState();
    });
  }

  void _checkInitialState() {
    final userState = context.read<AppUserCubit>().state;
    if (userState is AppUserLoggedIn) {
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    context.go('/home');
  }

  void _navigateToSignIn() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    context.go('/signin');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          // Listen to AuthBloc for auth completion
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                _navigateToHome();
              } else if (state is AuthInitial || state is AuthFailure) {
                _navigateToSignIn();
              }
            },
          ),
          // Listen to AppUserCubit for immediate state changes
          BlocListener<AppUserCubit, AppUserState>(
            listener: (context, state) {
              if (state is AppUserLoggedIn) {
                _navigateToHome();
              } else if (state is AppUserInitial) {
                _navigateToSignIn();
              }
            },
          ),
        ],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.dashboard,
                size: 80,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 20),
              Text(
                'Boarding App',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
