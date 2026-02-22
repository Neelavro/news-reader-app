

import 'package:assessment_task/domain/entities/news_entity.dart';

class NewsModel{
  final int? id;
  final String? title;
  final String? description;
  final String? imagePath;
  final bool? bookMark;

  NewsModel({
    this.id,
    this.title,
    this.description,
    this.imagePath,
    this.bookMark
  });

  factory NewsModel.fromJson(Map<String, dynamic> jsonBody){
    return NewsModel(
        id: jsonBody['id'],
        title : jsonBody['title'],
        description : jsonBody['description'],
        imagePath : jsonBody['imagePath'],
        bookMark: jsonBody['bookMark']?? false
    );
  }
  NewsEntity toEntity(){
    return NewsEntity(id: id!, title: title!, description: description!, imagePath: imagePath,bookMark: bookMark!);
  }
}