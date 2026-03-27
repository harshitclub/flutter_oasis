import 'package:flutter/material.dart';
import 'gallery_screen.dart';
import 'itinerary_screen.dart';

class DestinationDetailScreen extends StatelessWidget {
  final String title;
  final String image;

  const DestinationDetailScreen({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    // A huge block of text to demonstrate scrolling
    const String hugeText = """
Discover the unparalleled beauty of this historic destination. Nestled perfectly between towering mountains and crystal-clear waters, it offers an escape unlike any other. 

History & Culture:
For centuries, this land has been a melting pot of art, philosophy, and architectural marvels. Walking through the cobblestone streets feels like stepping back in time. You will find ancient temples sitting in perfect harmony with modern cafes. The locals are incredibly welcoming, eager to share their traditions and folklore. 

Culinary Excellence:
The food scene here is world-renowned. From street-side vendors selling hot, savory pastries to Michelin-starred restaurants offering avant-garde tasting menus, your tastebuds will never be bored. Make sure to try the local seafood, caught fresh daily, and the regional spices that give the dishes their unique kick.

Nature & Adventure:
If you step just outside the city limits, you are greeted by endless hiking trails. The flora and fauna are diverse and protected. In the spring, the valleys explode with colorful blossoms, while autumn brings a crisp, golden hue to the forests. Whether you want to kayak in the tranquil bays or summit the highest peaks, the adventure is waiting.

This is not just a vacation; it is a profound journey into a world of wonder. Take your time, get lost in the alleys, and let the magic of the city guide you.
""";

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image with Back Button
            Stack(
              children: [
                Image.network(
                  image,
                  width: double.infinity,
                  height: 400,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () =>
                          Navigator.pop(context), // <-- Change made right here!
                    ),
                  ),
                ),
              ],
            ),
            // Content pulled up over the image slightly
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const Icon(
                          Icons.bookmark_border,
                          size: 30,
                          color: Color(0xFF0F766E),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        _ActionChip(
                          title: 'Gallery',
                          icon: Icons.photo,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GalleryScreen(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        _ActionChip(
                          title: 'Itinerary',
                          icon: Icons.map,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ItineraryScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Overview',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // HUGE Text block here
                    const Text(
                      hugeText,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.8,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionChip({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      backgroundColor: const Color(0xFFF1F5F9),
      avatar: Icon(icon, color: const Color(0xFF0F766E), size: 18),
      label: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF0F766E),
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
      onPressed: onTap,
    );
  }
}
