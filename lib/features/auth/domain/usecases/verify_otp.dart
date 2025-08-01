import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/entities/user.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class VerifyOTP implements UseCase<User, VerifyOTPParams> {
  final AuthRepository authRepository;
  VerifyOTP(this.authRepository);

  @override
  Future<Either<Failure, User>> call(VerifyOTPParams params) async {
    return await authRepository.verifyOTP(
      email: params.email,
      token: params.token,
    );
  }
}

class VerifyOTPParams {
  final String email;
  final String token;

  VerifyOTPParams({required this.email, required this.token});
}
