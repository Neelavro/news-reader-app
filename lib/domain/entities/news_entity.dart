

import 'package:equatable/equatable.dart';

class NewsEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String? imagePath;
  bool bookMark;

  NewsEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.bookMark,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    imagePath,
    bookMark,
  ];
}