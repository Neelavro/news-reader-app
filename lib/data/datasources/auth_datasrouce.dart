

import 'package:assessment_task/core/mock_api.dart';

class AuthDatasource{

  ApiServiceProvider apiServiceProvider;
  AuthDatasource({required this.apiServiceProvider});

  Future<Map<String,dynamic>> login(Map<String,dynamic> payload)async{
    final response = apiServiceProvider.post(payload);
    return response;
  }
}