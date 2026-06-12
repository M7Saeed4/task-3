import 'package:flutter/material.dart';
import '../models/product.dart';


class FavoritesProvider extends ChangeNotifier {
  
  final List<Product> _favorites = [];

 
  List<Product> get favorites => _favorites;

  
  int get itemCount => _favorites.length;

  
  void addToFavorites(Product product) {
    _favorites.add(product);
    notifyListeners(); 
  }

  
  void removeFromFavorites(Product product) {
    _favorites.remove(product);
    notifyListeners(); 
  }

  
  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      removeFromFavorites(product);
    } else {
      addToFavorites(product);
    }
  }

  
  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }
}
