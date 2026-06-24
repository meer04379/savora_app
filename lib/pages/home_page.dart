import 'package:flutter/material.dart';
import 'package:savora_app/widgets/category_section.dart';
import 'package:savora_app/model/food_model.dart';
import 'package:savora_app/services/food_api_service.dart';
import 'package:savora_app/pages/food_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedCategory = 'Food';
  List<FoodItem> _foodItems = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadFoodItems(_selectedCategory); // app khulte hi 'Food' load hoga
  }

  // ── API se data fetch karta hai ──
  Future<void> _loadFoodItems(String category) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final items = await FoodApiService.getFoodByCategory(category);
      setState(() {
        _foodItems = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Kuch ghalat hogaya, dobara try karein';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Header ──
            const Text(
              'Welcome to Savora 🍽️',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Text(
              'Fresh • Fast • Delicious',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF4EC9C3),
              ),
            ),

            const SizedBox(height: 24),

            // ── Category Section ──
            CategorySection(
              onCategorySelected: (category) {
                setState(() {
                  _selectedCategory = category;
                });
                _loadFoodItems(category); // ← naya data fetch karo
              },
            ),

            const SizedBox(height: 24),

            // ── Menu Title ──
            Text(
              '$_selectedCategory Menu',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // ── Content (Grid / Loading / Error) ──
            Expanded(
              child: _buildContent(),
            ),

          ],
        ),
      ),
    );
  }

  // ── Loading, Error, ya Grid dikhata hai ──
  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF4EC9C3),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _loadFoodItems(_selectedCategory),
              child: const Text('Dobara try karein'),
            ),
          ],
        ),
      );
    }

    if (_foodItems.isEmpty) {
      return const Center(child: Text('Koi item nahi mila'));
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: _foodItems.length,
      itemBuilder: (context, index) {
        return _FoodCard(food: _foodItems[index]);
      },
    );
  }
}

// ── Food Card Widget ──
class _FoodCard extends StatelessWidget {
  final FoodItem food;

  const _FoodCard({required this.food});

  @override
  Widget build(BuildContext context) {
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
        decoration: BoxDecoration(
          color: const Color(0xFF4EC9C3),
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // ── Background Image ──
            Positioned.fill(
              child: Image.network(
                food.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: Colors.grey[300]);
                },
              ),
            ),

            // ── Dark overlay ──
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.6),
                    ],
                  ),
                ),
              ),
            ),

            // ── Name + Price ──
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '\$${food.price}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}