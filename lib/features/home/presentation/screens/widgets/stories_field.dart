import 'package:flutter/material.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/story_item.dart';

class StoriesField extends StatelessWidget {
  const StoriesField({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      const StoryItem(label: "You", add: true),
      const StoryItem(label: "Edein"),
      const StoryItem(label: "Sumei"),
      const StoryItem(label: "Dicak"),
      const StoryItem(label: "Vilen"),
    ];

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        padding: const EdgeInsets.only(right: 8),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => items[i],
      ),
    );
  }
}
