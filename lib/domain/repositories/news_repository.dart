

import 'package:assessment_task/data/datasources/news_datasource.dart';
import 'package:assessment_task/domain/entities/news_entity.dart';

abstract class NewsRepository{

  Future<List<NewsEntity>> getAllNews();
  Future<NewsEntity> updateNews(int id, Map<String, dynamic> payload);

}