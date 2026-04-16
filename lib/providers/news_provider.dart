import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<News> _items = [];
  List<News> _filteredItems = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<News> get items => _filteredItems;
  List<News> get favoriteItems => _items.where((item) => item.isFavorite).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _items = await _apiService.fetchDantriNews();
      _filteredItems = _items;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint("Lỗi Provider: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredItems = _items;
    } else {
      _filteredItems = _items
          .where((item) => item.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(String link) {
    final index = _items.indexWhere((item) => item.link == link);
    if (index != -1) {
      _items[index].isFavorite = !_items[index].isFavorite;
      notifyListeners();
    }
  }
}
