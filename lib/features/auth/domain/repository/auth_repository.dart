import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/common/entities/user.dart';
import 'package:fpdart/fpdart.dart';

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
  Future<Either<Failure, void>> verifyOTP({
    required String email,
    required String token,
  });
  Future<Either<Failure, void>> resendOTP({required String email});
  Future<Either<Failure, User>> signinWithGoogle();
  Future<Either<Failure, User>> currentUser();
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> forgotPassword({required String email});
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  });
}
