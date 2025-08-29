import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/post_model.dart';

class PostService {
  Future<List<PostModel>> getPosts(int page, {int limit = 10}) async {
    try {
      // Load the JSON file
      final String jsonString =
          await rootBundle.loadString('assets/data/posts.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> allPosts = jsonData['posts'];

      // Calculate pagination
      final int startIndex = (page - 1) * limit;
      final int endIndex = startIndex + limit;

      // Get the posts for the current page
      final List<dynamic> paginatedPosts =
          allPosts.skip(startIndex).take(limit).toList();

      return paginatedPosts.map((json) => PostModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load posts: $e');
    }
  }
}
