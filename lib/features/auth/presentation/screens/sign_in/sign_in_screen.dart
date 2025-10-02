import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/core/router/app_router.dart';
import 'package:social_network_app/core/utils/context_extention.dart';
import 'package:social_network_app/core/widgets/common_background.dart';
import 'package:social_network_app/features/auth/presentation/screens/widgets/auth_common_text_field.dart';
import 'package:social_network_app/gen/assets.gen.dart';
import 'package:social_network_app/gen/fonts.gen.dart';

@RoutePage()
class SignInScreen extends HookConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white);
    final controller = useTextEditingController();
    final checkbox = useValueNotifier(false);
    return SafeArea(
      child: Scaffold(
        body: CommonBackground(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: context.screenHeight * 0.05),
                  Text(
                    "Ciao",
                    style: TextStyle(fontFamily: FontFamily.waterfall, fontSize: 128, color: Colors.white),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Sign in",
                      style: const TextStyle(fontFamily: FontFamily.inter, fontWeight: FontWeight.w700, fontSize: 30, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Email input
                  AuthCommonTextField(hintText: "Email/phone number", controller: controller),
                  const SizedBox(height: 20),
                  AuthCommonTextField(
                    hintText: "Password",
                    controller: controller,
                    obscureText: true,
                    suffixIcon: const Icon(Icons.visibility_off, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      ValueListenableBuilder(
                        valueListenable: checkbox,
                        builder: (context, value, __) {
                          return Checkbox(
                            value: value,
                            onChanged: (newValue) {
                              if (newValue != null) checkbox.value = newValue;
                            },
                            side: const BorderSide(color: Colors.white),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          );
                        },
                      ),
                      Text("Remember me", style: textTheme),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text("Forgot password", style: textTheme?.copyWith(color: Color(0xFF3B21B2))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF635A8F),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () {
                        context.router.replace(HomeRoute());
                      },
                      child: const Text(
                        "Sign in",
                        style: TextStyle(fontFamily: FontFamily.inter, fontWeight: FontWeight.w700, fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text("Or sign in with", style: textTheme),
                  const SizedBox(height: 15),
                  Container(
                    width: 40,
                    height: 40,
                    clipBehavior: Clip.hardEdge,
                    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: Assets.images.ggLogo.image(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t have an account?", style: textTheme),
                      SizedBox(width: 10),
                      GestureDetector(
                        onTap: () => context.router.replace(SignUpRoute()),
                        child: Text(
                          "Sign up",
                          style: TextStyle(fontFamily: "Poppins", fontWeight: FontWeight.bold, color: Color(0xFF3B21B2)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
