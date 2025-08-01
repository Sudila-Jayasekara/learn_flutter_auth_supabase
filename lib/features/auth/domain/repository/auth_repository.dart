import 'package:fpdart/fpdart.dart';
import 'package:learn_flutter_auth_with_bloc/core/error/failure.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, void>> signupWithEmailPassword({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> signinWithEmailPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> verifyOTP({
    required String email,
    required String token,
  });

  Future<Either<Failure, void>> resendOTP({required String email});
}
