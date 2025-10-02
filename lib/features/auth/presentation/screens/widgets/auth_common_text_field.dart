import 'package:flutter/material.dart';
import 'package:social_network_app/gen/fonts.gen.dart';

class AuthCommonTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final double? width;
  final double? height;
  final bool obscureText;
  final Widget? suffixIcon;

  const AuthCommonTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.width,
    this.height,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white, fontFamily: FontFamily.poppins),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(fontFamily: FontFamily.poppins, color: Colors.white70),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.white, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }
}
