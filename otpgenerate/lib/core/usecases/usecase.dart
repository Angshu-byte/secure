import 'package:dartz/dartz.dart';
import 'package:otpgenerate/core/error/failures.dart';

//Type Success return type and Params Parameter input type String ,bool or int

//call Params parms ,,,,,Params is a input data type and params is a variable

// Usecase = business action contract

// Type = success result type

// Params = input type

// Either = failure OR success

// call() = makes class callable
abstract class Usecase<Type, Params> {
  Future<Either<Failures, Type>> call(Params params);
}

class NoParams {}
