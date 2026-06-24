class FoodItem {
  final String id;
  final String name;
  final String image;
  final double price; // ← khud generate karenge

  FoodItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      price: _generatePrice(), // random ya fixed price
    );
  }

  // ── Price generate karne ka function ──
  static double _generatePrice() {
    final prices = [3.99, 4.99, 5.99, 6.99, 7.99, 8.99];
    prices.shuffle();
    return prices.first;
  }
}