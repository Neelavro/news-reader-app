


import 'package:assessment_task/core/constants.dart';
import 'package:assessment_task/provider/news_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/news_card.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsProvider>().getAllNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.newspaper, color: Color(0xFF38BDF8), size: 24),
            SizedBox(width: 8),
            Text(
              'NewsFlow',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF94A3B8)),
            onPressed: ()
            {
              currentUser.value = null;
              Navigator.pushReplacementNamed(context, '/login');
            }
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, news, _) {
          if (news.isLoading) return const LoadingView();
          if (news.hasError) return ErrorView(
            message: news.errorMessage,
            onRetry: () => news.getAllNews(),
          );
          if (news.isEmpty) return const EmptyView();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: news.news.length,
            itemBuilder: (context, index) {
              final article = news.news[index];
              return Selector<NewsProvider, bool>(
                selector: (_, provider) => provider.news[index].bookMark,
                builder: (context, isBookmarked, _) {
                  return NewsCard(
                    title: article.title,
                    description: article.description,
                    imagePath: article.imagePath ?? null,
                    isBookmarked: isBookmarked,
                    onBookmarkTap: () =>
                        context.read<NewsProvider>().toggleBookmark(index,article),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}






