import 'package:flutter/material.dart';

class ItineraryScreen extends StatelessWidget {
  const ItineraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3-Day Itinerary')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          _TimelineItem(
            day: 'Day 1',
            title: 'Arrival & City Center',
            desc:
                'Check into the hotel, grab a local coffee, and explore the main plaza and historic monuments.',
            isLast: false,
          ),
          _TimelineItem(
            day: 'Day 2',
            title: 'Mountain Excursion',
            desc:
                'Early morning hike to the summit. Packed lunch at the peak, followed by a cable car ride down.',
            isLast: false,
          ),
          _TimelineItem(
            day: 'Day 3',
            title: 'Culinary Tour & Departure',
            desc:
                'Visit the local spice markets, take a 2-hour cooking class, and head to the airport.',
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String day;
  final String title;
  final String desc;
  final bool isLast;

  const _TimelineItem({
    required this.day,
    required this.title,
    required this.desc,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The Line and Dot
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: Color(0xFF0F766E),
                shape: BoxShape.circle,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 100,
                color: const Color(0xFF0F766E).withOpacity(0.3),
              ),
          ],
        ),
        const SizedBox(width: 20),
        // The Text Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                day,
                style: const TextStyle(
                  color: Color(0xFF0F766E),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                desc,
                style: const TextStyle(color: Color(0xFF64748B), height: 1.5),
              ),
              const SizedBox(height: 30), // Spacing before next item
            ],
          ),
        ),
      ],
    );
  }
}
