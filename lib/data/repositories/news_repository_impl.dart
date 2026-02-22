


import 'package:assessment_task/data/datasources/news_datasource.dart';
import 'package:assessment_task/domain/repositories/news_repository.dart';

import '../../domain/entities/news_entity.dart';
import '../models/news_model.dart';

class NewsRepositoryImpl extends NewsRepository{

  NewsDatasource newsDatasource;

  NewsRepositoryImpl({required this.newsDatasource});

  @override
  Future<List<NewsEntity>> getAllNews()async{
    final response = await newsDatasource.getAllNews();
    List<NewsModel> models = (response as List)
        .map((json) => NewsModel.fromJson(json as Map<String, dynamic>))
        .toList();
    List<NewsEntity> entities = models
        .map((model) => model.toEntity())
        .toList();
    return entities;
  }

  @override
  Future<NewsEntity> updateNews(int id, Map<String, dynamic> payload)async{
    final response = await newsDatasource.updateNews(id, payload);
    final model = NewsModel.fromJson(response);
    final entity = model.toEntity();
    return entity;

  }

}