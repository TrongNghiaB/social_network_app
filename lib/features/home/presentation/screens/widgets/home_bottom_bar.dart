import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/features/home/presentation/providers.dart';
import 'package:social_network_app/features/home/presentation/screens/widgets/home_bottom_nav_item.dart';

class HomeBottomBar extends ConsumerWidget {
  const HomeBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(homeTabProvider);

    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BottomAppBar(
        elevation: 0,
        color: const Color(0xFFE7E7E7),
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HomeBottomNavItem(
                icon: currentTab == 0 ? Icons.home_filled : Icons.home_outlined,
                onPressed: () => ref.read(homeTabProvider.notifier).state = 0,
              ),
              HomeBottomNavItem(
                icon: currentTab == 1
                    ? Icons.chat_bubble
                    : Icons.chat_bubble_outline,
                onPressed: () => ref.read(homeTabProvider.notifier).state = 1,
              ),
              const SizedBox(width: 40), // chừa chỗ cho FAB
              HomeBottomNavItem(icon: Icons.person_outline),
              HomeBottomNavItem(icon: Icons.notifications_none),
            ],
          ),
        ),
      ),
    );
  }
}
