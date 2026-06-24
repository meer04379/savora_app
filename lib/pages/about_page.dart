import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              // ── Logo ──
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF4EC9C3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  color: Colors.white,
                  size: 45,
                ),
              ),

              const SizedBox(height: 16),

              // ── App Name ──
              const Text(
                'SAVORA',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 4),

              // ── Tagline ──
              const Text(
                'Fresh • Fast • Delicious',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF4EC9C3),
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 24),

              // ── Description Card ──
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Savora helps you discover and order delicious meals '
                  'in just a few taps. From quick snacks to hearty meals, '
                  'we bring great food right to your doorstep — fresh, '
                  'fast, and always delicious.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ── Contact Info ──
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _InfoRow(icon: Icons.email_outlined, text: 'support@savora.com'),
                    const Divider(height: 24),
                    _InfoRow(icon: Icons.phone_outlined, text: '+92 300 1234567'),
                    const Divider(height: 24),
                    _InfoRow(icon: Icons.language_outlined, text: 'www.savora.com'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ── Social Icons ──
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SocialIcon(icon: Icons.facebook),
                  const SizedBox(width: 16),
                  _SocialIcon(icon: Icons.camera_alt_outlined), // Instagram placeholder
                  const SizedBox(width: 16),
                  _SocialIcon(icon: Icons.alternate_email), // Twitter/X placeholder
                ],
              ),

              const SizedBox(height: 24),

              // ── Version ──
              const Text(
                'Version 1.0.0',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}

// ── Info Row Widget ──
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF4EC9C3), size: 20),
        const SizedBox(width: 12),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

// ── Social Icon Widget ──
class _SocialIcon extends StatelessWidget {
  final IconData icon;

  const _SocialIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF4EC9C3), size: 22),
    );
  }
}