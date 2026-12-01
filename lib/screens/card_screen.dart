import 'package:flutter/material.dart';
import 'package:news_app/widgets/card_item.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Category'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: CardItem(categoryName: 'Sports'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: CardItem(categoryName: 'Business'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: CardItem(categoryName: 'Technology'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: CardItem(categoryName: 'Science'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
