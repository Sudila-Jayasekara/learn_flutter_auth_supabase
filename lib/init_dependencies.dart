import 'package:get_it/get_it.dart';
import 'package:learn_flutter_auth_with_bloc/core/secrets/supabase_secrets.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/repository/auth_repository.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/usecases/user_sign_in.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/usecases/user_sign_up.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/usecases/verify_otp.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/usecases/resend_otp.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/bloc/auth_bloc.dart';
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

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      userSignUp: serviceLocator(),
      userSignIn: serviceLocator(),
      verifyOTP: serviceLocator(),
      resendOTP: serviceLocator(),
    ),
  );
}
