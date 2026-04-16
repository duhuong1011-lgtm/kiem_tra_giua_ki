import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final News news;
  const DetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final newsProv = Provider.of<NewsProvider>(context);
    // Kiểm tra yêu thích dựa trên tiêu đề bài báo
    final isFav = newsProv.favoriteItems.any((item) => item.title == news.title);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nội dung chi tiết"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HIỂN THỊ ẢNH AN TOÀN ---
            Image.network(
              news.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              // Xử lý nếu link ảnh từ Dân trí bị lỗi định dạng hoặc lỗi header
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 250,
                  color: Colors.grey[200],
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      Text("Không thể tải ảnh", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Ngày đăng: ${news.pubDate}",
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const Divider(height: 30),

                  // Tóm tắt tin (đã được làm sạch HTML)
                  Text(
                    news.description,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Nội dung chi tiết
                  Text(
                    news.content,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Nguồn: Báo Dân trí",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        onPressed: () {
          newsProv.toggleFavorite(news.title);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(isFav ? "Đã bỏ yêu thích" : "Đã thêm vào yêu thích")),
          );
        },
        child: Icon(
          isFav ? Icons.favorite : Icons.favorite_border,
          color: Colors.white,
        ),
      ),
    );
  }
}