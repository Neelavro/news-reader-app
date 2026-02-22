

import 'package:assessment_task/core/constants.dart';
import 'package:assessment_task/domain/entities/user_entity.dart';
import 'package:assessment_task/domain/usecases/auth_usecase.dart';
import 'package:flutter/cupertino.dart';

class AuthProvider extends ChangeNotifier{

  AuthUsecase? usecase;

  UserEntity? userEntity;

  bool isLoading = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login()async{

    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 1));

    Map<String, dynamic> payload = {
      'email': emailController.text,
      'password': passwordController.text
    };
    userEntity = await usecase!.login(payload);
    currentUser.value = userEntity!;
    isLoading = false;
    notifyListeners();
  }

}