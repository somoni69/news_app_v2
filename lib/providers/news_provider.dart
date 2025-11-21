import 'package:flutter/material.dart';
import '../../services/news_service.dart';
import '../../models/article.dart';
import '../../locator.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService _newsService = getIt<NewsService>();

  List<Article> _articles = [];
  bool _isLoading = false;
  String? _error;

  String _selectedCategory = 'All';

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  final List<String> categories = [
    'All',
    'Business',
    'Entertainment',
    'Health',
    'Science',
    'Sports',
    'Technology',
  ];

  Future<void> fetchArticles({String? query}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final categoryParam = _selectedCategory == 'All'
          ? null
          : _selectedCategory;

      _articles = await _newsService.fetchNews(
        category: categoryParam,
        query: query,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    fetchArticles();
  }

  void search(String query) {
    fetchArticles(query: query);
  }
}
