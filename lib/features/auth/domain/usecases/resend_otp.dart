import 'package:fpdart/fpdart.dart';
import 'package:learn_flutter_auth_with_bloc/core/error/failure.dart';
import 'package:learn_flutter_auth_with_bloc/core/usecase/usecase.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/repository/auth_repository.dart';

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
