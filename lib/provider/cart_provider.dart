import 'package:flutter/material.dart';
import 'package:module/models/product.dart';

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  void addToCart(Product p) {
    if (_items.containsKey(p.id)) {
      _items[p.id]!.quantity += 1;
    } else {
      _items[p.id] = CartItem(product: p, quantity: 1);
    }
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void increase(int productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity += 1;
      notifyListeners();
    }
  }

  void decrease(int productId) {
    if (!_items.containsKey(productId)) return;
    final current = _items[productId]!;
    if (current.quantity > 1) {
      current.quantity -= 1;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  double totalAmount() {
    double total = 0;
    for (var item in _items.values) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
