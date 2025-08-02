import 'package:boarding/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:boarding/core/secrets/supabase_secrets.dart';
import 'package:boarding/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:boarding/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:boarding/features/auth/domain/usecases/current_user.dart';
import 'package:boarding/features/auth/domain/usecases/forget_password.dart';
import 'package:boarding/features/auth/domain/usecases/resend_otp.dart';
import 'package:boarding/features/auth/domain/usecases/reset_password.dart';
import 'package:boarding/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:boarding/features/auth/domain/usecases/user_log_out.dart';
import 'package:boarding/features/auth/domain/usecases/user_sign_in.dart';
import 'package:boarding/features/auth/domain/usecases/user_sign_up.dart';
import 'package:boarding/features/auth/domain/usecases/verify_otp.dart';
import 'package:boarding/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();
  final supabase = await Supabase.initialize(
    url: SupabaseSecrets.url,
    anonKey: SupabaseSecrets.anonKey,
  );
  serviceLocator.registerLazySingleton(() => supabase.client);
}

void _initAuth() {
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(serviceLocator()),
  );

  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(() => UserSignUp(serviceLocator()));
  serviceLocator.registerFactory(() => UserSignIn(serviceLocator()));
  serviceLocator.registerFactory(() => VerifyOTP(serviceLocator()));
  serviceLocator.registerFactory(() => ResendOTP(serviceLocator()));
  serviceLocator.registerFactory(() => SignInWithGoogle(serviceLocator()));
  serviceLocator.registerFactory(() => CurrentUser(serviceLocator()));
  serviceLocator.registerFactory(() => UserLogOut(serviceLocator()));
  serviceLocator.registerFactory(() => ForgotPassword(serviceLocator()));
  serviceLocator.registerFactory(() => ResetPassword(serviceLocator()));

  //core
  serviceLocator.registerLazySingleton(() => AppUserCubit());

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      userSignUp: serviceLocator(),
      userSignIn: serviceLocator(),
      verifyOTP: serviceLocator(),
      resendOTP: serviceLocator(),
      signInWithGoogle: serviceLocator(),
      currentUser: serviceLocator(),
      userLogOut: serviceLocator(),
      forgotPassword: serviceLocator(),
      resetPassword: serviceLocator(),
      appUserCubit: serviceLocator(),
    ),
  );
}
