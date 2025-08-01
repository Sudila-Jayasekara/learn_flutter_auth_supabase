import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class ResendOTP implements UseCase<void, ResendOTPParams> {
  final AuthRepository authRepository;
  ResendOTP(this.authRepository);

  @override
  Future<Either<Failure, void>> call(ResendOTPParams params) async {
    return await authRepository.resendOTP(email: params.email);
  }
}

class ResendOTPParams {
  final String email;

  ResendOTPParams({required this.email});
}
