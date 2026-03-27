import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          ListTile(
            title: Text('Push Notifications'),
            trailing: Icon(Icons.toggle_on, color: Color(0xFF0F766E), size: 40),
          ),
          ListTile(
            title: Text('Location Services'),
            trailing: Icon(Icons.toggle_off, color: Colors.grey, size: 40),
          ),
          Divider(),
          ListTile(
            title: Text('Privacy Policy'),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            title: Text('Terms of Service'),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
