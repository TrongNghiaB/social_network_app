import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/core/widgets/common_background.dart';
import 'package:social_network_app/features/chat/presentation/screens/chat_screen.dart';
import 'package:social_network_app/features/home/presentation/providers.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/home_add_post_button.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/home_bottom_bar.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/post_card.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/stories_field.dart';
import 'package:social_network_app/gen/fonts.gen.dart';

@RoutePage()
class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(homeTabProvider);
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: HomeAddPostButton(
          onTap: () {
            // ví dụ: mở màn hình tạo post / signin
            // context.router.replace(const SignInRoute());
          },
        ),
        bottomNavigationBar: const HomeBottomBar(),
        body: CommonBackground(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: IndexedStack(
              index: tab,
              children: [
                // ====== TAB 0: HOME (y như code cũ) ======
                NestedScrollView(
                  floatHeaderSlivers: true,
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverAppBar(
                        floating: true,
                        snap: true,
                        backgroundColor: Colors.transparent,
                        title: const Text(
                          "Ciao",
                          style: TextStyle(
                            fontFamily: FontFamily.waterfall,
                            fontSize: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ];
                  },
                  body: ListView(
                    children: [
                      // SizedBox(height: 20),
                      StoriesField(),
                      SizedBox(height: 16),
                      PostCard(
                        avatarUrl: "https://i.pravatar.cc/100?img=12",
                        userName: "Edein Vindain",
                        timeAgo: "5 minute",
                        text:
                            "This is a beautiful sky that i took last week.\nit’s great, right ? :)",
                        tags: ["Beauty_nature", "Clound"],
                        imageUrl:
                            "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop",
                        likes: 999,
                        comments: 320,
                      ),
                      SizedBox(height: 16),
                      PostCard(
                        avatarUrl: "https://i.pravatar.cc/100?img=5",
                        userName: "Dian Cinne",
                        timeAgo: "10 minute",
                        text:
                            "Purple vibes make everything better.\nCan’t stop staring ✨",
                        tags: ["Aesthetic", "Purple"],
                        imageUrl:
                            "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop",
                        likes: 321,
                        comments: 42,
                      ),
                    ],
                  ),
                ),

                // ====== TAB 1: CHAT (không sidebar) ======
                const ChatScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
