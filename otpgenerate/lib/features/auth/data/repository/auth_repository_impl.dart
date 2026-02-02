import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/exceptions.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:otpgenerate/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:otpgenerate/features/auth/domain/entity/user_entity.dart';
import 'package:otpgenerate/features/auth/domain/repository/auth_repository.dart';

// Repository takes it from data source
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource, required this.authLocalDatasource});

  @override
  Future<Either<Failures, UserEntity?>> getCurrentUser() async {
    try {
      final user = await authLocalDatasource.getCachedUser();
      return Right(user);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failures, bool>> isAuthenticated() async {
    try {
      final token = await authLocalDatasource.getCachedToken();
      return Right(token != null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failures, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDatasource.login(email, password);
      await authLocalDatasource.cacheToken('mock_token${user.id}');
      await authLocalDatasource.cacheUser(user);
      return Right(user);
    } on InvalidCredentialsException {
      return Left(InvalidCredentialsFailure());
    } on ServerException {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failures, void>> logout() async {
    try {
      await authRemoteDatasource.logout();
      await authLocalDatasource.clearToken();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
