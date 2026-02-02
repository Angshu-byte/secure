import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failures, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failures, void>> logout();

  Future<Either<Failures, UserEntity?>> getCurrentUser();
  Future<Either<Failures, bool>> isAuthenticated();
}
