import 'package:flutter/material.dart';
import 'article_detail_screen.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Journals')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            elevation: 0, // Flat design
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFE2E8F0)), // Light border
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                'The Nomads Guide: Entry ${index + 1}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: const Text(
                'Tips on packing light and traveling far...',
                style: TextStyle(color: Colors.grey),
              ),
              trailing: const Icon(Icons.menu_book),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ArticleDetailScreen(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
