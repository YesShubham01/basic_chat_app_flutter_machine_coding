import 'package:flutter/material.dart';
import 'package:machine_coding_test/data/models/appdata_model.dart';

class ChatScreen extends StatelessWidget {
  final Chat chatData;
  const ChatScreen({super.key, required this.chatData});

  @override
  Widget build(BuildContext context) {
    final List<Message> messages = chatData.messages;
    return Scaffold(
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(messages[index].text),
            subtitle: Text(messages[index].senderName ?? "User"),
          );
        },
      ),
    );
  }
}
