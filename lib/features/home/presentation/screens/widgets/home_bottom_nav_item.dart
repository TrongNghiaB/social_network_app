import 'package:flutter/material.dart';

class HomeBottomNavItem extends StatelessWidget {
  const HomeBottomNavItem({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: Icon(icon));
  }
}
