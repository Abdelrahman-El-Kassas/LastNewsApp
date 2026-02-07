import 'package:dio/dio.dart';
import 'package:news/models/articalmodel.dart';

class NewsService {
  final Dio dio;
  final String category;
  NewsService(this.dio,  {this.category="general"});

  Future<List<ArticleModel>> getnews() async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apikey=dc0a42d39f47465a86178b86cde7a728&category=$category',
    );
    // ignore: unused_local_variable
    Map<String, dynamic> jsonData = response.data;
    // ignore: avoid_print
    List<dynamic> articles = jsonData['articles'];
    List<ArticleModel> articlesList = [];
    for (var article in articles) {
      ArticleModel articleModel = ArticleModel(
        image: article['urlToImage'],
        title: article['title'],
        subtitle: article['description'],
        urll: article['url'],
      );
      articlesList.add(articleModel);
    }

    return articlesList;
  }
}
