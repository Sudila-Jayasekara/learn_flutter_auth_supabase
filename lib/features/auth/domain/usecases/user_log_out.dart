import 'package:boarding/core/error/failure.dart';
import 'package:boarding/core/usecase/usecase.dart';
import 'package:boarding/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserLogOut implements UseCase<void, NoParams> {
  final AuthRepository authRepository;

  UserLogOut(this.authRepository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await authRepository.logout();
  }
}
