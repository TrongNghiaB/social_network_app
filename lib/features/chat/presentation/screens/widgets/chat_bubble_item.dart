import 'package:flutter/material.dart';

class ChatBubbleItem extends StatelessWidget {
  const ChatBubbleItem({super.key, required this.name, required this.url});
  final String name;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 30, backgroundImage: NetworkImage(url)),
        const SizedBox(height: 6),
        Text(name, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}
