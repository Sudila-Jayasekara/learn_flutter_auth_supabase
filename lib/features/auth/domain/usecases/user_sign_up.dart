import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserSignUp implements UseCase<void, UserSignUpParams> {
  final AuthRepository authRepository;
  UserSignUp(this.authRepository);

  @override
  Future<Either<Failure, void>> call(UserSignUpParams params) async {
    return await authRepository.signupWithEmailPassword(
      firstName: params.firstName,
      lastName: params.lastName,
      email: params.email,
      password: params.password,
    );
  }
}

class UserSignUpParams {
  final String firstName;
  final String lastName;
  final String email;
  final String password;

  UserSignUpParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
  });
}
