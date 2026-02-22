
import 'package:assessment_task/domain/entities/user_entity.dart';
import 'package:assessment_task/domain/repositories/auth_repository.dart';

class AuthUsecase{

  AuthRepository authRepository;

  AuthUsecase(this.authRepository);

  Future<UserEntity> login(Map<String, dynamic> payload)async{
    return await authRepository.login(payload);
  }

}