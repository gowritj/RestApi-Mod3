import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:module/models/product.dart';

class ProductProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  List<Product> _products = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      // Using fakestoreapi which returns a list of products
      final res = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );
      if (res.statusCode == 200) {
        final List<dynamic> data = json.decode(res.body);
        _products = data.map((e) => Product.fromJson(e)).toList();
      } else {
        _error = 'Server error: ${res.statusCode}';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
