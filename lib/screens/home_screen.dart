import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.dataModel?.articles;
          if (data == null) {
            value.getNews();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) => NewsItem(article: data[index]),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
