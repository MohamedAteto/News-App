import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

class CardItem extends StatelessWidget {
  final String categoryName;

  const CardItem({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade600,
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          if (context.mounted) {
            context.read<ArticleProvider>().ClearArticals();
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(search: categoryName),
            ),
          );
        },

        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              categoryName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
