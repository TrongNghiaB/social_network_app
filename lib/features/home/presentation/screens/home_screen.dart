// lib/features/home/presentation/screens/home_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/core/router/app_router.dart';
import 'package:social_network_app/core/widgets/common_background.dart';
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
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: HomeAddPostButton(
          onTap: () {
            context.router.replace(const SignInRoute());
          },
        ),
        bottomNavigationBar: const HomeBottomBar(),
        body: CommonBackground(
          child: NestedScrollView(
            floatHeaderSlivers: true,
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  floating: true,
                  snap: true,
                  backgroundColor: Colors.transparent,
                  title: Text(
                    "Ciao",
                    style: const TextStyle(fontFamily: FontFamily.waterfall, fontSize: 50, color: Colors.white),
                  ),
                ),
              ];
            },
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView(
                children: const [
                  SizedBox(height: 20),
                  StoriesField(),
                  SizedBox(height: 16),
                  PostCard(
                    avatarUrl: "https://i.pravatar.cc/100?img=12",
                    userName: "Edein Vindain",
                    timeAgo: "5 minute",
                    text: "This is a beautiful sky that i took last week.\nit’s great, right ? :)",
                    tags: ["Beauty_nature", "Clound"],
                    imageUrl: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop",
                    likes: 999,
                    comments: 320,
                  ),
                  SizedBox(height: 16),
                  PostCard(
                    avatarUrl: "https://i.pravatar.cc/100?img=5",
                    userName: "Dian Cinne",
                    timeAgo: "10 minute",
                    text: "Purple vibes make everything better.\nCan’t stop staring ✨",
                    tags: ["Aesthetic", "Purple"],
                    imageUrl: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop",
                    likes: 321,
                    comments: 42,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
