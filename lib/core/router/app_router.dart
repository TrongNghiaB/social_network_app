import 'package:auto_route/auto_route.dart';
import 'package:social_network_app/features/auth/presentation/screens/sign_in/sign_in_screen.dart';
import 'package:social_network_app/features/auth/presentation/screens/sign_up/sign_up_screen.dart';
import 'package:social_network_app/features/chat/presentation/screens/chat_screen.dart';
import 'package:social_network_app/features/home/presentation/screens/home_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SignInRoute.page, path: "/sign_in"),
    AutoRoute(page: SignUpRoute.page, path: "/sign_up"),
    AutoRoute(page: HomeRoute.page, path: "/home", initial: true),
    AutoRoute(page: ChatRoute.page, path: "/chat"),
  ];
}

final appRouter = AppRouter();
