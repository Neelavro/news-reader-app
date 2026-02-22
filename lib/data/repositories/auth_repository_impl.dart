

import 'package:assessment_task/core/constants.dart';
import 'package:assessment_task/data/datasources/auth_datasrouce.dart';
import 'package:assessment_task/data/models/user_model.dart';
import 'package:assessment_task/domain/entities/user_entity.dart';
import 'package:assessment_task/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository{

  AuthDatasource authDatasource;

  AuthRepositoryImpl({required this.authDatasource});

  @override
  Future<UserEntity> login(Map<String, dynamic> payload)async{
    final response =await authDatasource.login(payload);
    print(response);
    response.addAll({'id': 1});
    UserModel userModel = UserModel.fromJson(response);
    UserEntity  userEntity = userModel.toEntity();
    return userEntity;
  }

}