import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PostCard extends HookConsumerWidget {
  const PostCard({
    super.key,
    required this.avatarUrl,
    required this.userName,
    required this.timeAgo,
    required this.text,
    required this.tags,
    required this.imageUrl,
    required this.likes,
    required this.comments,
  });

  final String avatarUrl;
  final String userName;
  final String timeAgo;
  final String text;
  final List<String> tags;
  final String imageUrl;
  final int likes;
  final int comments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final like = useState(false);
    final textTheme = Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 0.5),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(radius: 20, backgroundImage: NetworkImage(avatarUrl)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName, style: textTheme?.copyWith(fontWeight: FontWeight.w600)),
                    Row(
                      children: [
                        Text("$timeAgo · ", style: textTheme?.copyWith(fontSize: 12, color: Colors.white70)),
                        const Icon(Icons.group_outlined, color: Colors.white70, size: 15),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 10),
          Text(text, style: textTheme?.copyWith(color: Colors.white)),
          const SizedBox(height: 8),

          // tags
          Wrap(
            spacing: 6,
            children: tags.map((t) => Text("#$t", style: textTheme?.copyWith(color: Colors.white70))).toList(),
          ),
          const SizedBox(height: 12),

          // image
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: 16 / 11,
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 12),

          // actions
          Row(
            children: [
              GestureDetector(
                onTap: () => like.value = !like.value,
                child: Icon(
                  like.value ? Icons.favorite_sharp : Icons.favorite_border,
                  color: like.value ? Colors.red : Colors.white70,
                  size: 22,
                ),
              ),
              const SizedBox(width: 6),
              Text("$likes", style: textTheme?.copyWith(color: Colors.white70)),
              const SizedBox(width: 16),
              const Icon(Icons.mode_comment_outlined, color: Colors.white70, size: 22),
              const SizedBox(width: 6),
              Text("$comments", style: textTheme?.copyWith(color: Colors.white70)),
              const Spacer(),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle),
                child: const Icon(Icons.send_outlined, color: Colors.white70, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
