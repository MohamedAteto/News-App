import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  // Added const constructor
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SearchBar(
              leading: const Icon(Icons.search),
              hintText: 'Search about....',
              onSubmitted: (value) {
                final query = value.trim();
                if (query.isNotEmpty) {
                  context.read<ArticleProvider>().getNewsByTitle(name: query);
                }
              },
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Consumer<ArticleProvider>(
                builder: (context, value, child) {
                  final data = value.searchDataModel?.articles;
                  if (data == null || data.isEmpty) {
                    return const Center(child: Text('No Data found'));
                  }

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(4, 8, 4, 28),
                    children: [
                      const Text(
                        'Top stories',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff172b3d),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'The latest headlines, all in one place.',
                        style: TextStyle(color: Colors.blueGrey.shade600),
                      ),
                      const SizedBox(height: 18),
                      ...data.map((article) => NewsItem(article: article)),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
