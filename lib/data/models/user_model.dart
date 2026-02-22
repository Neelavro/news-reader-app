
import 'package:assessment_task/domain/entities/user_entity.dart';

class UserModel{
  final int? id;
  final String? email;

  UserModel({
    this.id,
    this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> jsonBody){
    return UserModel(
        id: jsonBody['id'],
        email : jsonBody['email'],
    );
  }
 UserEntity toEntity(){
    return UserEntity(id: id!, email: email!);
  }
}