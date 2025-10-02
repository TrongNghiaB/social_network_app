import 'package:flutter/material.dart';

class ChatTile extends StatelessWidget {
  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.avatar,
    this.onTap,
  });

  final String name;
  final String message;
  final String time;
  final String avatar;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: SizedBox(
        width: 50,
        height: 50,
        child: CircleAvatar(backgroundImage: NetworkImage(avatar)),
      ),
      title: Text(name, style: const TextStyle(color: Colors.white)),
      subtitle: Text(message, style: const TextStyle(color: Colors.white70)),
      trailing: Text(time, style: const TextStyle(color: Colors.white70)),
    );
  }
}
