import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticlesService {
  static Dio dio = Dio();
  static Future<Articles> fetchData({required String search}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$search&apiKey=c74c59440664470f864529c4775056ba",
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }

  static Future<Articles> Search({required String name}) async {
    final Response response = await dio.get(
      "https://newsapi.org/v2/everything?q=$name&from=2026-11-01&sortBy=publishedAt&apiKey=c74c59440664470f864529c4775056ba",
    );
    return Articles.fromJson(response.data);
  }
}
