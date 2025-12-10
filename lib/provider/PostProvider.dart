import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:module/model/PostModel.dart';

import 'package:http/http.dart' as http;

class PostProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<PostModel> _posts = [];
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<PostModel> get posts => _posts;
  final String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  
  
  Future <void>fetchPosts() async{
    setLoading(true);
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        final List<dynamic> postJson = json.decode(response.body);
        _posts = postJson.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts');
      }
    } catch (e) {
      print(e);
    } finally {
      setLoading(false);
    }
  }
}
