import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:savora_app/provider/favorite_provider.dart';
import 'package:savora_app/pages/food_detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF7F7),
      body: SafeArea(
        child: Consumer<FavoriteProvider>(
          builder: (context, favProvider, child) {
            final favorites = favProvider.favorites;

            // ── Favorites Empty Hai ──
            if (favorites.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 70, color: Colors.grey),
                    SizedBox(height: 12),
                    Text(
                      'No favorites yet',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            // ── Favorites Mein Items Hain ──
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Title ──
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                  child: Text(
                    'My Favorites',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),

                // ── Items List ──
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final food = favorites[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FoodDetailPage(food: food),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [

                              // ── Image ──
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  food.image,
                                  width: 65,
                                  height: 65,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 65,
                                      height: 65,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.fastfood),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 12),

                              // ── Name + Price ──
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      food.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '\$${food.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Color(0xFF4EC9C3),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // ── Remove Heart Button ──
                              GestureDetector(
                                onTap: () {
                                  favProvider.toggleFavorite(food);
                                },
                                child: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 24,
                                ),
                              ),

                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

              ],
            );
          },
        ),
      ),
    );
  }
}