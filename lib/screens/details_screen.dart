import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class DetailsScreen extends StatelessWidget {
  final ArticleModel article;
  const DetailsScreen({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f8fb),
      appBar: AppBar(title: const Text("Story")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              article.imageUrl,
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 230,
                color: const Color(0xffe8eef5),
                child: const Center(
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 72,
                    color: Color(0xff123B63),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TOP STORY",
                    style: TextStyle(
                      color: Color(0xff123B63),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 29,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff172b3d),
                    ),
                  ),
                  if (article.description.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Text(
                      article.description,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.5,
                        color: Colors.blueGrey.shade700,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        color: Color(0xff123B63),
                        size: 19,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          article.author.isEmpty ? "News desk" : article.author,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Icon(
                        Icons.access_time,
                        color: Color(0xff123B63),
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        article.publishedAt.length >= 10
                            ? article.publishedAt.substring(0, 10)
                            : article.publishedAt,
                        style: TextStyle(color: Colors.blueGrey.shade600),
                      ),
                    ],
                  ),
                  const Divider(height: 34),
                  Text(
                    article.content.isEmpty
                        ? article.description
                        : article.content.replaceAll(
                            RegExp(r'\s*\[.*?\]\s*$'),
                            '',
                          ),
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Color(0xff33475b),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
