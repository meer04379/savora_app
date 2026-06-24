import 'package:flutter/material.dart';
import 'package:savora_app/model/food_model.dart';
import 'package:provider/provider.dart';
import 'package:savora_app/provider/cart_provider.dart';
import 'package:savora_app/pages/checkout_page.dart';
import 'package:savora_app/provider/favorite_provider.dart';

class FoodDetailPage extends StatefulWidget {
  final FoodItem food;

  const FoodDetailPage({super.key, required this.food});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  int _quantity = 1;

  void _increment() {
    setState(() {
      _quantity++;
    });
  }

  void _decrement() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;
    final totalPrice = food.price * _quantity;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ── Back Button + Heart Icon ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // ── Back Button ──
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.arrow_back, size: 20),
                    ),
                  ),

                  // ── Heart Icon (Favorite) ──
                  Consumer<FavoriteProvider>(
                    builder: (context, favProvider, child) {
                      final isFav = favProvider.isFavorite(food.id);

                      return GestureDetector(
                        onTap: () {
                          favProvider.toggleFavorite(food);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            size: 20,
                            color: isFav ? Colors.red : Colors.black,
                          ),
                        ),
                      );
                    },
                  ),

                ],
              ),

              const SizedBox(height: 24),

              // ── Food Image ──
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF4EC9C3),
                      width: 4,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    food.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.fastfood, size: 60),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ── Name ──
              Text(
                food.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // ── Description (generic, kyunke API se nahi milti) ──
              Text(
                'Delicious and freshly made just for you.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 20),

              // ── Price + Quantity Row ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4EC9C3),
                    ),
                  ),

                  // ── Quantity Selector ──
                  Row(
                    children: [
                      _QtyButton(icon: Icons.remove, onTap: _decrement),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          '$_quantity',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      _QtyButton(icon: Icons.add, onTap: _increment),
                    ],
                  ),
                ],
              ),

              const Spacer(),

              // ── Add to Cart Button ──
              // ── Add to Cart + Order Now Buttons ──
          Row(
            children: [

    // ── Add to Cart (Outline Button) ──
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    context.read<CartProvider>().addToCart(food, _quantity);
                    ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${food.name} added to cart!'),
                      backgroundColor: const Color(0xFF4EC9C3),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                Navigator.pop(context);
              },
              child: Container(
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: const Color(0xFF4EC9C3), width: 2),
                ),
                child: const Center(
                  child: Text(
                    'Add to Cart',
                    style: TextStyle(
                      color: Color(0xFF4EC9C3),
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

    // ── Order Now (Filled Button) ──
          Expanded(
            child: GestureDetector(
              onTap: () {
                 // ── Pehle cart mein add karo (silently) ──
                context.read<CartProvider>().addToCart(food, _quantity);
                Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutPage(
                  
                ),
              ),
            );
          },
          child: Container(
            height: 55,
              decoration: BoxDecoration(
                color: const Color(0xFF4EC9C3),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Text(
                  'Order Now',
                  style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ),
      ),

    ],
  ),

            ],
          ),
        ),
      ),
    );
  }
}

// ── Quantity Button Widget ──
class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF4EC9C3)),
      ),
    );
  }
}