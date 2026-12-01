import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
  Articles? searchDataModel;

  Future<void> getNews({required String search}) async {
    dataModel = await ArticlesService.fetchData(search: search);
    notifyListeners();
  }

  Future<void> getNewsByTitle({required String name}) async {
    searchDataModel = await ArticlesService.Search(name: name);

    notifyListeners();
  }

  void ClearArticals() {
    dataModel = null;
  }
}
