
import 'package:assessment_task/domain/entities/news_entity.dart';
import 'package:assessment_task/domain/entities/user_entity.dart';
import 'package:assessment_task/domain/repositories/auth_repository.dart';
import 'package:assessment_task/domain/repositories/news_repository.dart';

class NewsUsecase{

  NewsRepository newsRepository;

  NewsUsecase(this.newsRepository);

  Future<List<NewsEntity>> getAllNews()async{
    return await newsRepository.getAllNews();
  }
  Future<NewsEntity> updateNews(int id,Map<String, dynamic> payload)async{
    return await newsRepository.updateNews(id, payload);
  }

}