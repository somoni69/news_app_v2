import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/article.dart';

class NewsService {
  // Мы не создаем Dio() здесь, мы его принимаем!
  final Dio _dio;

  NewsService(this._dio); 

  final String _baseUrl = 'https://newsdata.io/api/1/news';

  Future<List<Article>> fetchNews({String? category, String? query}) async {
    try {
      final apiKey = dotenv.env['API_KEY'];
      
      final params = {
        'apikey': apiKey,
        'language': 'ru', // Или 'en', если хочешь английские новости
        if (category != null) 'category': category.toLowerCase(),
        if (query != null && query.isNotEmpty) 'q': query,
      };

      final response = await _dio.get(_baseUrl, queryParameters: params);

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['results'] == null) return [];
        
        final List<dynamic> results = data['results'];
        // Фильтруем новости без картинок, чтобы лента была красивой (по желанию)
        return results
            .map((json) => Article.fromJson(json))
           // .where((article) => article.imageUrl != null) 
            .toList();
      } else {
        throw Exception('Failed to load news');
      }
    } on DioException catch (e) {
      // Dio ошибка (нет интернета, 404, 500)
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}