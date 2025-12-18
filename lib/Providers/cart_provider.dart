import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> cart = [];

  void addCartProduct(Map<String, dynamic> product) {
    cart.add(product);
    notifyListeners();
  }

  void removeCartProduct(Map<String, dynamic> product) {
    cart.remove(product);
    notifyListeners();
  }
}
