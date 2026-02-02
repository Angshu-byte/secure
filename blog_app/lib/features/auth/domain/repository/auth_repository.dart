import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/common/entity/user.dart';
import 'package:fpdart/fpdart.dart';

//here we need dependency to check failure sucess,
//it decides the structure failure or succes
abstract interface class AuthRepository {
  Future<Either<Failures, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failures, User>> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<Either<Failures, User>> currentUser();
}
