import 'package:flutter/material.dart';

class LWAMPage extends StatelessWidget {
  const LWAMPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('About LWAM', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text(
              'LWAM (demo) — This is where you describe your organization, mission, contact details, and links. '
              'Replace this with your real content or load it from your server.'),
          SizedBox(height: 16),
          Text('Contact', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Email: contact@example.com\nPhone: +251 9xx xxx xxxx'),
        ],
      ),
    );
  }
}
