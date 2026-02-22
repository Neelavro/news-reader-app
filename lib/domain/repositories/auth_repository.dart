

import 'package:assessment_task/data/datasources/auth_datasrouce.dart';
import 'package:assessment_task/domain/entities/user_entity.dart';

abstract class AuthRepository{

  Future<UserEntity> login(Map<String, dynamic> payload);

}