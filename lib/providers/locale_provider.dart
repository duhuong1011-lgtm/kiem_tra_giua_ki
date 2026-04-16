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
        final List<dynamic> newsList = data['items'];

        return newsList.map((jsonItem) {
          // Xử lý lấy link ảnh từ trường thumbnail hoặc bóc tách từ description
          String imgUrl = jsonItem['thumbnail'] ?? "";
          if (imgUrl.isEmpty || !imgUrl.contains("http")) {
            String desc = jsonItem['description'] ?? "";
            RegExp regExp = RegExp(r'src="([^"]+)"');
            Match? match = regExp.firstMatch(desc);
            if (match != null) imgUrl = match.group(1) ?? "";
          }

          // Làm sạch mô tả (xóa thẻ HTML)
          String cleanDesc = (jsonItem['description'] ?? "")
              .replaceAll(RegExp(r'<[^>]*>'), '')
              .trim();

          return News(
            title: jsonItem['title'] ?? '',
            description: cleanDesc,
            content: jsonItem['content'] ?? cleanDesc,
            imageUrl: imgUrl.isNotEmpty ? imgUrl : "https://via.placeholder.com/400x250.png?text=Dantri",
            pubDate: jsonItem['pubDate'] ?? '',
            link: jsonItem['link'] ?? '',
          );
        }).toList();
      } else {
        throw Exception("Lỗi tải tin");
      }
    } catch (e) {
      throw Exception("Lỗi kết nối: $e");
    }
  }
}