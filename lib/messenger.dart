import 'package:flutter/material.dart';

class MessengerPage extends StatelessWidget {
  const MessengerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Simple demo chat list
    final conversations = List.generate(8, (i) => 'Conversation ${i + 1}');
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: conversations.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, i) {
        return ListTile(
          leading: CircleAvatar(child: Text('${i + 1}')),
          title: Text(conversations[i]),
          subtitle: const Text('Last message preview...'),
          trailing: Text('2:3$i pm'),
          onTap: () {
            // open conversation
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatThread(title: conversations[i])));
          },
        );
      },
    );
  }
}

class ChatThread extends StatelessWidget {
  final String title;
  const ChatThread({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Chat thread (demo)')),
    );
  }
}
