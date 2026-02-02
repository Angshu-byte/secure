import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/core/usecases/usecase.dart';
import 'package:otpgenerate/features/auth/domain/entity/user_entity.dart';
import 'package:otpgenerate/features/auth/domain/repository/auth_repository.dart';

//Type Success return type and Params Parameter input type String ,bool or int

//call Params parms ,,,,,Params is a input data type and params is a variable

// Usecase = business action contract

// Type = success result type

// Params = input type

// Either = failure OR success

// call() = makes class callable
class LoginUsecase implements Usecase<UserEntity, LoginParams> {
  final AuthRepository repository;

  LoginUsecase({required this.repository});

  @override
  Future<Either<Failures, UserEntity>> call(params) async {
    return await repository.login(
      email: params.email,
      password: params.password,
    );
  }
}

class LoginParams {
  final String email;
  final String password;

  LoginParams({required this.email, required this.password});
}
