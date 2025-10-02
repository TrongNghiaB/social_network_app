import 'package:flutter/material.dart';

class HomeBottomBar extends StatelessWidget {
  const HomeBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BottomAppBar(
        elevation: 0,
        color: Color(0xFFE7E7E7),
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _NavItem(icon: Icons.home_filled, selected: true),
              _NavItem(icon: Icons.chat_bubble_outline),
              SizedBox(width: 40), // space for FAB
              _NavItem(icon: Icons.person_outline),
              _NavItem(icon: Icons.notifications_none),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, this.selected = false});

  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        // TODO: switch tab
      },
      icon: Icon(icon, color: Color(0xFF635A8F)),
    );
  }
}
