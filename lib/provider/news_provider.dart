import 'package:assessment_task/domain/entities/news_entity.dart';
import 'package:assessment_task/domain/usecases/news_usecase.dart';
import 'package:flutter/foundation.dart';

class NewsProvider extends ChangeNotifier {
  NewsUsecase? usecase;

  List<NewsEntity> news = [];

  bool isLoading = false;
  bool hasError = false;
  bool isEmpty = false;

  String errorMessage = '';

  Future<void> getAllNews() async {
    isLoading = true;
    hasError = false;
    isEmpty = false;
    notifyListeners();
    await Future.delayed(Duration(seconds: 1), () {
      print("This runs after 2 seconds!");
    });
    try {
      final response = await usecase!.getAllNews();
      news = response;
      isEmpty = response.isEmpty;
    } catch (e) {
      hasError = true;
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  void toggleBookmark(int index, NewsEntity article) async{
    news[index].bookMark = !news[index].bookMark;
    notifyListeners();
    final payload = {
      'id': article.id,
      'title': article.title,
      'description': article.description,
      'imagePath': article.imagePath,
      'bookMark': news[index].bookMark, // already toggled value
    };
    print(payload);

    await usecase!.updateNews(article.id, payload);

  }
}
