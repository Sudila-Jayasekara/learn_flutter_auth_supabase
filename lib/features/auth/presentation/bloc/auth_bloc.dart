import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:boarding/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/core/common/entities/user.dart';
import 'package:boarding/features/auth/domain/usecases/current_user.dart';
import 'package:boarding/features/auth/domain/usecases/forget_password.dart';
import 'package:boarding/features/auth/domain/usecases/resend_otp.dart';
import 'package:boarding/features/auth/domain/usecases/reset_password.dart';
import 'package:boarding/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:boarding/features/auth/domain/usecases/user_log_out.dart';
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
  final CurrentUser _currentUser;
  final UserLogOut _userLogOut;
  final ForgotPassword _forgotPassword;
  final ResetPassword _resetPassword;
  final AppUserCubit _appUserCubit;

  AuthBloc({
    required UserSignUp userSignUp,
    required UserSignIn userSignIn,
    required VerifyOTP verifyOTP,
    required ResendOTP resendOTP,
    required SignInWithGoogle signInWithGoogle,
    required CurrentUser currentUser,
    required UserLogOut userLogOut,
    required ForgotPassword forgotPassword,
    required ResetPassword resetPassword,
    required AppUserCubit appUserCubit,
  }) : _userSignUp = userSignUp,
       _userSignIn = userSignIn,
       _verifyOTP = verifyOTP,
       _resendOTP = resendOTP,
       _signInWithGoogle = signInWithGoogle,
       _currentUser = currentUser,
       _userLogOut = userLogOut,
       _forgotPassword = forgotPassword,
       _resetPassword = resetPassword,
       _appUserCubit = appUserCubit,
       super(AuthInitial()) {
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthSignIn>(_onAuthSignIn);
    on<AuthVerifyOTP>(_onAuthVerifyOTP);
    on<AuthResendOTP>(_onAuthResendOTP);
    on<AuthSignInWithGoogle>(_onAuthSignInWithGoogle);
    on<AuthIsUserLoggedIn>(_onAuthIsUserLoggedIn);
    on<AuthForgotPassword>(_onAuthForgotPassword);
    on<AuthResetPassword>(_onAuthResetPassword);
    on<AuthLogout>(_onAuthLogout);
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
    res.fold((failure) {
      debugPrint('Sign up failure: ${failure.message}');
      emit(AuthFailure(failure.message));
    }, (success) => emit(AuthOTPSent(event.email)));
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
      } else {
        emit(AuthFailure(failure.message));
      }
    }, (user) => _emitAuthSuccess(user, emit));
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
      (user) => emit(AuthOTPVerified()),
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
    }, (user) => _emitAuthSuccess(user, emit));
  }

  FutureOr<void> _onAuthIsUserLoggedIn(
    AuthIsUserLoggedIn event,
    Emitter<AuthState> emit,
  ) async {
    final res = await _currentUser(NoParams());
    res.fold(
      (onLeft) => emit(AuthFailure(onLeft.message)),
      (onRight) => _emitAuthSuccess(onRight, emit), //onRight is User
    );
  }

  FutureOr<void> _onAuthForgotPassword(
    AuthForgotPassword event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _forgotPassword(ForgotPasswordParams(email: event.email));
    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthPasswordResetSent(event.email)),
    );
  }

  FutureOr<void> _onAuthResetPassword(
    AuthResetPassword event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _resetPassword(
      ResetPasswordParams(
        email: event.email,
        token: event.token,
        newPassword: event.newPassword,
      ),
    );
    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthPasswordResetSuccess()),
    );
  }

  FutureOr<void> _onAuthLogout(
    AuthLogout event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userLogOut(NoParams());
    res.fold((failure) => emit(AuthFailure(failure.message)), (_) {
      _appUserCubit.updateUser(null);
      emit(AuthLoggedOut());
    });
    return Future.value();
  }

  void _emitAuthSuccess(User user, Emitter<AuthState> emit) {
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user));
  }
}
