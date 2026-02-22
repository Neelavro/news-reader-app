

import 'package:assessment_task/core/mock_api.dart';

class NewsDatasource{

  ApiServiceProvider apiServiceProvider;
  NewsDatasource({required this.apiServiceProvider});

  Future<T> getAllNews<T>()async{
    final response = await apiServiceProvider.get();
    return response;
  }
  Future<Map<String,dynamic>> updateNews(int id,Map<String,dynamic> payload)async{
    final response = apiServiceProvider.update(id,payload);
    return response;
  }
}