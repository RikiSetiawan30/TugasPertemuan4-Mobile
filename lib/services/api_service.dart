import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  final String apiKey = '35dde25c0231421fb4936049b350b7a0';

  Future<List<Article>> fetchNews() async {
    final wsjUrl = Uri.parse(
        'https://newsapi.org/v2/everything?domains=wsj.com&apiKey=$apiKey');

    final wsjResponse = await http.get(wsjUrl);

    if (wsjResponse.statusCode == 200) {
      final data = json.decode(wsjResponse.body);
      final List articlesJson = data['articles'];
      if (articlesJson.isNotEmpty) {
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      }
    }

    // fallback ke top-headlines US jika WSJ kosong
    final fallbackUrl = Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey');
    final fallbackResponse = await http.get(fallbackUrl);
    if (fallbackResponse.statusCode == 200) {
      final data = json.decode(fallbackResponse.body);
      final List articlesJson = data['articles'];
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    }

    throw Exception('Failed to load news');
  }
}
