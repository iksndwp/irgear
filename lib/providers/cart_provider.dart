import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => [..._items];

  int get itemCount => _items.length;

  double get totalPrice {
    double total = 0;
    for (var product in _items) {
      total += product.price;
    }
    return total;
  }

  void addProduct(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeProduct(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void checkout() {
    clearCart();
  }
}