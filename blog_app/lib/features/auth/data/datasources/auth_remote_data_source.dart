//only  api calls not dependency
import 'dart:io';
import 'package:blog_app/core/error/exceptions.dart';
import 'package:blog_app/features/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Session? get currentUserSession;
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<UserModel?> getCurrentUserData();
}

class AuthRemoteDataSourceImpl
    implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Session? get currentUserSession =>
      supabaseClient.auth.currentSession;

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth
          .signInWithPassword(
            password: password,
            email: email,
          );

      // debugPrint('Auth response: $response');
      // debugPrint('User: ${response.user}');
      // debugPrint('Session: ${response.session}');

      if (response.user == null) {
        throw ServerException('User is null');
      }
      return UserModel.fromJson(
        response.user!.toJson(),
      ).copyWith(email: email);
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  // void testInternet() async {
  //   try {
  //     final result = await InternetAddress.lookup('google.com');
  //     debugPrint('Internet OK: $result');
  //   } catch (e) {
  //     debugPrint('NO INTERNET: $e');
  //   }
  // }

  @override
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // debugPrint('Name: $name');
      // debugPrint('Email: $email');
      // debugPrint('Password length: ${password.length}');
      // debugPrint('Before signUp API call');
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {'name': name},
      );
      // debugPrint('After signUp API call');

      // debugPrint('User: ${response.user}');
      // debugPrint('Session: ${response.session}');
      if (response.user == null) {
        throw ServerException('User is null');
      }
      return UserModel.fromJson(
        response.user!.toJson(),
      ).copyWith(email: email);
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if (currentUserSession != null) {
        final userData = await supabaseClient
            .from('profiles')
            .select()
            .eq('id', currentUserSession!.user.id);
        return UserModel.fromJson(
          userData.first,
        ).copyWith(email: currentUserSession!.user.email);
      }
      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
