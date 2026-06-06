import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

/// ApiService — demonstrates REST API integration with JSONPlaceholder.
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> fetchPosts() async {
    final res = await http.get(Uri.parse('$_baseUrl/posts'));
    if (res.statusCode != 200) {
      throw Exception('Failed to fetch posts (${res.statusCode})');
    }
    final List data = jsonDecode(res.body) as List;
    return data
        .map((j) => PostModel.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<List<dynamic>> fetchUsers() async {
    final res = await http.get(Uri.parse('$_baseUrl/users'));
    if (res.statusCode != 200) {
      throw Exception('Failed to fetch users (${res.statusCode})');
    }
    return jsonDecode(res.body) as List;
  }
}
