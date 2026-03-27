import 'package:flutter/material.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Places')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SavedItem(title: 'Kyoto, Japan', subtitle: 'Added 2 days ago'),
          _SavedItem(title: 'Banff, Canada', subtitle: 'Added 1 week ago'),
          _SavedItem(
            title: 'Machu Picchu, Peru',
            subtitle: 'Added 1 month ago',
          ),
        ],
      ),
    );
  }
}

class _SavedItem extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SavedItem({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: ListTile(
        leading: const Icon(Icons.bookmark, color: Color(0xFF0F766E)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.close,
          color: Colors.grey,
        ), // Simulating a delete button
      ),
    );
  }
}
