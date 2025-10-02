import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network_app/core/widgets/common_search_text_field.dart';
import 'package:social_network_app/features/chat/presentation/screens/widgets/chat_bubble_item.dart';
import 'package:social_network_app/features/chat/presentation/screens/widgets/chat_tile.dart';

@RoutePage()
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        CommonSearchTextField(onChanged: (v) {}, onSubmitted: (v) {}),
        const SizedBox(height: 10),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            separatorBuilder: (context, index) {
              return SizedBox(width: 10);
            },
            itemBuilder: (context, index) {
              return ChatBubbleItem(
                name: "You",
                url: "https://i.pravatar.cc/100?img=66",
              );
            },
            itemCount: 10,
          ),
        ),
        const Divider(color: Colors.white24),
        Expanded(
          child: ListView(
            children: const [
              ChatTile(
                name: "Edein Vindain",
                message: "huhu.. I meat u, do u wann..",
                time: "7:00",
                avatar: "https://i.pravatar.cc/100?img=12",
              ),
              ChatTile(
                name: "David Cow",
                message: "Damn.. shut up",
                time: "6:30",
                avatar: "https://i.pravatar.cc/100?img=21",
              ),
              ChatTile(
                name: "Rabbit Mea",
                message: "The weather is good",
                time: "5:00",
                avatar: "https://i.pravatar.cc/100?img=47",
              ),
              ChatTile(
                name: "Eat meat",
                message: "What ur name?",
                time: "Sun",
                avatar: "https://i.pravatar.cc/100?img=5",
              ),
              ChatTile(
                name: "Even Dain",
                message: "Don’t play with me anymo...",
                time: "Sun",
                avatar: "https://i.pravatar.cc/100?img=18",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
