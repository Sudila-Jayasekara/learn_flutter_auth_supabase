part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthGoogleSignInLoading extends AuthState {}

final class AuthSuccess extends AuthState {
  final User user;
  AuthSuccess(this.user);
}

final class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}

final class AuthOTPSent extends AuthState {
  final String email;
  AuthOTPSent(this.email);
}

final class AuthOTPResent extends AuthState {
  final String email;
  AuthOTPResent(this.email);
}

final class AuthOTPVerified extends AuthState {}

final class AuthLoggedOut extends AuthState {}

final class AuthPasswordResetSent extends AuthState {
  final String email;
  AuthPasswordResetSent(this.email);
}

final class AuthPasswordResetSuccess extends AuthState {}
