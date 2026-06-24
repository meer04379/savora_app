import 'package:dio/dio.dart';
import 'package:savora_app/model/food_model.dart';

class FoodApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static final Dio _dio = Dio();

  // ── Category ke naam se API endpoint decide karta hai ──
  static Future<List<FoodItem>> getFoodByCategory(String category) async {
    String url;
    switch (category) {
      case 'Food':
        url = '$baseUrl/filter.php?c=Beef';
        break;
      case 'Snacks':
        url = '$baseUrl/filter.php?c=Starter';
        break;
      case 'Dessert':
        url = '$baseUrl/filter.php?c=Dessert';
        break;
      case 'Pakistani':
        url = '$baseUrl/filter.php?a=Pakistani';
        break;
      default:
        url = '$baseUrl/filter.php?c=Chicken'; // fallback
    }
    try {
      final response = await _dio.get(url);
      if (response.statusCode == 200) {
        final List meals = response.data['meals'] ?? [];
        return meals.map((meal) => FoodItem.fromJson(meal)).toList();
      } else {
        throw Exception('Failed to load food items');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    }
  }

  // ── Naam se search karta hai ──
  static Future<List<FoodItem>> searchFood(String query) async {
    final url = '$baseUrl/search.php?s=$query';

    try {
      final response = await _dio.get(url);

      if (response.statusCode == 200) {
        final List? meals = response.data['meals'];
        if (meals == null) return []; // kuch nahi mila

        return meals.map((meal) => FoodItem.fromJson(meal)).toList();
      } else {
        throw Exception('Failed to search food items');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    }
  }
}