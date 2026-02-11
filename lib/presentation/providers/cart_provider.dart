import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';

class CartProvider with ChangeNotifier {
  Map<int, CartItem> _items = {};

  Map<int, CartItem> get items => {..._items};
  int get itemCount => _items.length;
  double get totalAmount =>
      _items.values.fold(0, (sum, item) => sum + item.totalPrice);

  Future<void> addItem(Product product) async {
    if (_items.containsKey(product.id)) {
      _items[product.id] = _items[product.id]!.copyWith(
        quantity: _items[product.id]!.quantity + 1,
      );
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> removeItem(int productId) async {
    _items.remove(productId);
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> clearCart() async {
    _items.clear();
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = _items.map(
      (key, value) => MapEntry(key.toString(), value.quantity),
    );
    await prefs.setString('cart', json.encode(cartData));
  }

  Future<void> increaseQuantity(int productId) async {
    if (_items.containsKey(productId)) {
      _items[productId] = _items[productId]!.copyWith(
        quantity: _items[productId]!.quantity + 1,
      );
      await _saveToPrefs();
      notifyListeners();
    }
  }

  Future<void> decreaseQuantity(int productId) async {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items[productId] = _items[productId]!.copyWith(
          quantity: _items[productId]!.quantity - 1,
        );
        await _saveToPrefs();
        notifyListeners();
      } else {
        await removeItem(productId);
      }
    }
  }
}
