import 'package:flutter/material.dart';
import '../models/product.dart';

// FavoritesProvider extends ChangeNotifier — same pattern as CartProvider
class FavoritesProvider extends ChangeNotifier {
  // Private list to store favorite products
  final List<Product> _favorites = [];

  // Public getter so UI can read favorites
  List<Product> get favorites => _favorites;

  // Returns the total number of favorites
  int get itemCount => _favorites.length;

  // Add a product to favorites
  void addToFavorites(Product product) {
    _favorites.add(product);
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  // Remove a product from favorites
  void removeFromFavorites(Product product) {
    _favorites.remove(product);
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  // Toggle favorite status
  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      removeFromFavorites(product);
    } else {
      addToFavorites(product);
    }
  }

  // Check if a product is already in favorites
  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }
}
