import 'package:flutter/material.dart';
import 'product_model.dart';

class CartProvider extends ChangeNotifier {
  // Storing items inside a list
  final List<ProductModel> _cartItems = [];

  List<ProductModel> get cartItems => _cartItems;

  // Add item to cart
  void addToCart(ProductModel product) {
    _cartItems.add(product);
    notifyListeners(); // Refresh UIqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq
  }

  // Remove item from cart
  void removeFromCart(ProductModel product) {
    _cartItems.remove(product);
    notifyListeners(); // Refresh UI
  }

  // Clear entire cart
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
