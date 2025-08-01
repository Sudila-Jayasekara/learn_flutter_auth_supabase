import 'package:fpdart/fpdart.dart';
import 'package:learn_flutter_auth_with_bloc/core/error/failure.dart';
import 'package:learn_flutter_auth_with_bloc/core/usecase/usecase.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/entities/user.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/domain/repository/auth_repository.dart';

class UserSignUp implements UseCase<User, UserSignUpParams> {
  final AuthRepository authRepository;
  UserSignUp(this.authRepository);

  @override
  Future<Either<Failure, User>> call(UserSignUpParams params) async {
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
