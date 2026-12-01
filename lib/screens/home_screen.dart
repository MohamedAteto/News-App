import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/search_screen.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  final String search;

  HomeScreen({super.key, required this.search});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily News"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.dataModel?.articles;
          if (data == null) {
            value.getNews(search: search);
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
              children: [
                const Text(
                  "Top stories",
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff172b3d),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "The latest headlines, all in one place.",
                  style: TextStyle(color: Colors.blueGrey.shade600),
                ),
                const SizedBox(height: 18),
                ...data.map((article) => NewsItem(article: article)),
              ],
            );
          }
        },
      ),
    );
  }
}
