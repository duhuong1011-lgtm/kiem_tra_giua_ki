import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart'; // Import Service vừa tạo

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService(); // Khởi tạo Service

  List<News> _items = [];
  List<News> _filteredItems = [];
  bool _isLoading = false;

  List<News> get items => _filteredItems;
  List<News> get favoriteItems => _items.where((item) => item.isFavorite).toList();
  bool get isLoading => _isLoading;

  Future<void> fetchNews() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Gọi qua Service thay vì viết code http ở đây
      _items = await _apiService.fetchDantriNews();
      _filteredItems = _items;
    } catch (e) {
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

  void toggleFavorite(String title) {
    final index = _items.indexWhere((item) => item.title == title);
    if (index != -1) {
      _items[index].isFavorite = !_items[index].isFavorite;
      notifyListeners();
    }
  }
}