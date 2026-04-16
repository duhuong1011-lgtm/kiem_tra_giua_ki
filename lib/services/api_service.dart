import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  static const String rssUrl = "https://dantri.com.vn/rss/tin-moi-nhat.rss";
  static const String apiUrl = "https://api.rss2json.com/v1/api.json?rss_url=$rssUrl";

  Future<List<News>> fetchDantriNews() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> newsList = data['items'] ?? [];

        return newsList.map((jsonItem) => News.fromJson(jsonItem)).toList();
      } else {
        throw Exception("Lỗi server: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Lỗi kết nối: $e");
    }
  }
}
