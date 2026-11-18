import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;

  Future<void> getNews() async {
    dataModel = await ArticlesService.fetchData();
    notifyListeners();
  }
}
