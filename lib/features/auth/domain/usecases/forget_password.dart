import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class ForgotPassword implements UseCase<void, ForgotPasswordParams> {
  final AuthRepository authRepository;
  ForgotPassword(this.authRepository);

  @override
  Future<Either<Failure, void>> call(ForgotPasswordParams params) async {
    return await authRepository.forgotPassword(email: params.email);
  }
}

class ForgotPasswordParams {
  final String email;

  ForgotPasswordParams({required this.email});
}
