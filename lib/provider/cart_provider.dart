import 'package:flutter/material.dart';
import 'package:savora_app/model/food_model.dart';
import 'package:savora_app/model/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  // ── Cart ke items read karne ke liye ──
  List<CartItem> get items => _items;

  // ── Total items count ──
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // ── Total price ──
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);

  // ── Cart mein item add karo ──
  void addToCart(FoodItem food, int quantity) {
    final existingIndex = _items.indexWhere((item) => item.food.id == food.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(food: food, quantity: quantity));
    }

    notifyListeners();
  }

  // ── Quantity badhao ──
  void incrementQuantity(int index) {
    _items[index].quantity++;
    notifyListeners();
  }

  // ── Quantity kam karo ──
  void decrementQuantity(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  // ── Item remove karo ──
  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  // ── Cart clear karo ──
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}