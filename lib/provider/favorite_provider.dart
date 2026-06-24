import 'package:flutter/material.dart';
import 'package:savora_app/model/food_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<FoodItem> _favorites = [];

  List<FoodItem> get favorites => _favorites;

  // ── Check karo item favorite hai ya nahi ──
  bool isFavorite(String foodId) {
    return _favorites.any((item) => item.id == foodId);
  }

  // ── Toggle favorite (add/remove) ──
  void toggleFavorite(FoodItem food) {
    if (isFavorite(food.id)) {
      _favorites.removeWhere((item) => item.id == food.id);
    } else {
      _favorites.add(food);
    }
    notifyListeners();
  }
}