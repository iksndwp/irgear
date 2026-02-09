import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // ================= ADD =================
  void addToCart(Product product, {int quantity = 1}) {
    final index = _items.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(
        CartItem(product: product, quantity: quantity),
      );
    }
    notifyListeners();
  }

  // ================= REMOVE =================
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // ================= QTY =================
  void increaseQty(String productId) {
    final item = _items.firstWhere(
          (item) => item.product.id == productId,
    );
    item.quantity++;
    notifyListeners();
  }

  void decreaseQty(String productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // ================= TOTAL =================
  int get subtotal {
    return _items.fold(
      0,
          (sum, item) => sum + (item.product.finalPrice * item.quantity),
    );
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
