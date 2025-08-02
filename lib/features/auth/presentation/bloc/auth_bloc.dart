import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:boarding/features/auth/domain/entities/user.dart';
import 'package:boarding/features/auth/domain/usecases/resend_otp.dart';
import 'package:boarding/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:boarding/features/auth/domain/usecases/user_sign_in.dart';
import 'package:boarding/features/auth/domain/usecases/user_sign_up.dart';
import 'package:boarding/features/auth/domain/usecases/verify_otp.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;
  final VerifyOTP _verifyOTP;
  final ResendOTP _resendOTP;
  final SignInWithGoogle _signInWithGoogle;

  AuthBloc({
    required UserSignUp userSignUp,
    required UserSignIn userSignIn,
    required VerifyOTP verifyOTP,
    required ResendOTP resendOTP,
    required SignInWithGoogle signInWithGoogle,
  }) : _userSignUp = userSignUp,
       _userSignIn = userSignIn,
       _verifyOTP = verifyOTP,
       _resendOTP = resendOTP,
       _signInWithGoogle = signInWithGoogle,
       super(AuthInitial()) {
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthSignIn>(_onAuthSignIn);
    on<AuthVerifyOTP>(_onAuthVerifyOTP);
    on<AuthResendOTP>(_onAuthResendOTP);
    on<AuthSignInWithGoogle>(_onAuthSignInWithGoogle);
  }

  FutureOr<void> _onAuthSignUp(
    AuthSignUp event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userSignUp(
      UserSignUpParams(
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        password: event.password,
      ),
    );
    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (success) => emit(AuthOTPSent(event.email)),
    );
  }

  FutureOr<void> _onAuthSignIn(
    AuthSignIn event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userSignIn(
      UserSignInParams(email: event.email, password: event.password),
    );
    res.fold((failure) {
      debugPrint('Sign in failure: ${failure.message}');
      if (failure.message.contains('email_not_confirmed')) {
        emit(AuthOTPSent(event.email));
      }
      emit(AuthFailure(failure.message));
    }, (user) => emit(AuthSuccess(user)));
  }

  FutureOr<void> _onAuthVerifyOTP(
    AuthVerifyOTP event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _verifyOTP(
      VerifyOTPParams(email: event.email, token: event.token),
    );
    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  FutureOr<void> _onAuthResendOTP(
    AuthResendOTP event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _resendOTP(ResendOTPParams(email: event.email));
    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (success) => emit(AuthOTPResent(event.email)),
    );
  }

  FutureOr<void> _onAuthSignInWithGoogle(
    AuthSignInWithGoogle event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthGoogleSignInLoading());
    final res = await _signInWithGoogle(NoParams());
    res.fold((failure) {
      debugPrint('Sign in with Google failure: ${failure.message}');
      emit(AuthFailure(failure.message));
    }, (user) => emit(AuthSuccess(user)));
  }
}
