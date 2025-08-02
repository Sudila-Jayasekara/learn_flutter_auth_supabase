part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;

  AuthSignUp({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
  });
}

final class AuthVerifyOTP extends AuthEvent {
  final String email;
  final String token;

  AuthVerifyOTP({required this.email, required this.token});
}

final class AuthResendOTP extends AuthEvent {
  final String email;

  AuthResendOTP({required this.email});
}

final class AuthSignIn extends AuthEvent {
  final String email;
  final String password;

  AuthSignIn({required this.email, required this.password});
}

final class AuthSignInWithGoogle extends AuthEvent {}

final class AuthIsUserLoggedIn extends AuthEvent {}

final class AuthLogout extends AuthEvent {}

final class AuthForgotPassword extends AuthEvent {
  final String email;
  AuthForgotPassword({required this.email});
}

final class AuthResetPassword extends AuthEvent {
  final String email;
  final String token;
  final String newPassword;

  AuthResetPassword({
    required this.email,
    required this.token,
    required this.newPassword,
  });
}
