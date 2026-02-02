import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/core/usecases/usecase.dart';
import 'package:otpgenerate/features/auth/domain/entity/user_entity.dart';
import 'package:otpgenerate/features/auth/domain/repository/auth_repository.dart';

class GetCurrentUserUsecase
    implements Usecase<UserEntity?, NoParams> {
  final AuthRepository repository;
  GetCurrentUserUsecase({required this.repository});

  @override
  Future<Either<Failures, UserEntity?>> call(NoParams params) async {
    return await repository.getCurrentUser();
  }
}
