import 'package:otpgenerate/core/error/exceptions.dart';
import 'package:otpgenerate/features/auth/data/models/user_model.dart';

//API ///Raw data and gives it to auth repository

abstract class AuthRemoteDatasource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDatasource {
  @override
  Future<UserModel> login(String email, String password) async {
    //Actual API calls
    await Future.delayed(Duration(seconds: 1));
    if (email == 'test@test.com' && password == '123456') {
      return UserModel(
        id: '1',
        email: 'test@test.com',
        name: 'test user',
      );
    } else {
      throw InvalidCredentialsException();
    }
  }

  @override
  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 500));
  }
}
