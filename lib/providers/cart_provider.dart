import 'package:flutter/material.dart';
import '../models/product.dart';

// CartProvider extends ChangeNotifier — this is the core of Provider state management
// Any widget listening to this provider will rebuild when notifyListeners() is called
class CartProvider extends ChangeNotifier {
  // Private list to store cart items
  final List<Product> _cartItems = [];

  // Public getter so UI can read cart items
  List<Product> get cartItems => _cartItems;

  // Returns the total number of items in cart (used for badge counter)
  int get itemCount => _cartItems.length;

  // Returns total price of all cart items
  double get totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + item.price);

  // Add a product to the cart
  void addToCart(Product product) {
    _cartItems.add(product);
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  // Remove a product from the cart
  void removeFromCart(Product product) {
    _cartItems.remove(product);
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  // Check if a product is already in the cart
  bool isInCart(Product product) {
    return _cartItems.any((item) => item.id == product.id);
  }
}
