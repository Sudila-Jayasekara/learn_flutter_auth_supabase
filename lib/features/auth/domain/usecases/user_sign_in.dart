import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/entities/user.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserSignIn implements UseCase<User, UserSignInParams> {
  final AuthRepository repository;
  UserSignIn(this.repository);

  @override
  Future<Either<Failure, User>> call(UserSignInParams params) async {
    return await repository.signinWithEmailPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class UserSignInParams {
  final String email;
  final String password;

  UserSignInParams({required this.email, required this.password});
}
