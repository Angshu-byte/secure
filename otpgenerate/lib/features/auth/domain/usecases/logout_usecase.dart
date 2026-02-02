// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/core/usecases/usecase.dart';
import 'package:otpgenerate/features/auth/domain/repository/auth_repository.dart';

class LogoutUsecase implements Usecase<void, NoParams> {
  final AuthRepository repository;
  LogoutUsecase({required this.repository});

  @override
  Future<Either<Failures, void>> call(NoParams params) async {
    return await repository.logout();
  }
}
