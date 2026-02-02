import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/core/usecases/usecase.dart';
import 'package:otpgenerate/features/auth/domain/repository/auth_repository.dart';

class CheckAuthUsecase implements Usecase<bool, NoParams> {
  final AuthRepository repository;

  CheckAuthUsecase({required this.repository});

  @override
  Future<Either<Failures, bool>> call(NoParams params) async {
    return await repository.isAuthenticated();
  }
}
