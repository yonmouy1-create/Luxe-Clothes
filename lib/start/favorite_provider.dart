import 'package:flutter/material.dart';
import 'product_model.dart';


class FavoriteProvider extends ChangeNotifier {

  final List<ProductModel> _favoriteItems = [];

  List<ProductModel> get favoriteItems => _favoriteItems;

  // Check if an item is already favorited
  bool isProductFavorited(ProductModel product) {
    return _favoriteItems.any((item) => item.title == product.title);
  }

  // Add an item and refresh any active screens listening to it
  void addToFavorites(ProductModel product) {
    if (!isProductFavorited(product)) {
      _favoriteItems.add(product);
      notifyListeners();
    }
  }

  // Remove an item and refresh any active screens listening to it
  void removeFromFavorites(ProductModel product) {
    _favoriteItems.removeWhere((item) => item.title == product.title);
    notifyListeners();
  }
}
