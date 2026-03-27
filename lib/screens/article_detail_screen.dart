import 'package:flutter/material.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Journal Entry')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'The Nomads Guide to Packing Light',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'By Alex Traveler • May 14, 2026',
              style: TextStyle(
                color: Color(0xFF0F766E),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1454496522488-7a8e488e8606?auto=format&fit=crop&w=800&q=80',
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'The secret to happiness is freedom, and the secret to freedom is courage... and a very light backpack. \n\nWhen I first started traveling, I brought three suitcases. Today, I travel the world with a single 30-liter pack. Here is exactly what I pack, and why you should leave those extra shoes at home. \n\n1. The Rule of Three\nYou only need three shirts. One to wear, one to wash, and one to dry. It really is that simple...',
              style: TextStyle(
                fontSize: 18,
                height: 1.8,
                color: Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
