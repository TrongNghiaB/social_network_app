// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ChatBotScreen]
class ChatBotRoute extends PageRouteInfo<void> {
  const ChatBotRoute({List<PageRouteInfo>? children})
    : super(ChatBotRoute.name, initialChildren: children);

  static const String name = 'ChatBotRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ChatBotScreen();
    },
  );
}

/// generated route for
/// [ConversationDetailScreen]
class ConversationDetailRoute
    extends PageRouteInfo<ConversationDetailRouteArgs> {
  ConversationDetailRoute({
    Key? key,
    required String conversationId,
    required String title,
    List<PageRouteInfo>? children,
  }) : super(
         ConversationDetailRoute.name,
         args: ConversationDetailRouteArgs(
           key: key,
           conversationId: conversationId,
           title: title,
         ),
         initialChildren: children,
       );

  static const String name = 'ConversationDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConversationDetailRouteArgs>();
      return ConversationDetailScreen(
        key: args.key,
        conversationId: args.conversationId,
        title: args.title,
      );
    },
  );
}

class ConversationDetailRouteArgs {
  const ConversationDetailRouteArgs({
    this.key,
    required this.conversationId,
    required this.title,
  });

  final Key? key;

  final String conversationId;

  final String title;

  @override
  String toString() {
    return 'ConversationDetailRouteArgs{key: $key, conversationId: $conversationId, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConversationDetailRouteArgs) return false;
    return key == other.key &&
        conversationId == other.conversationId &&
        title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ conversationId.hashCode ^ title.hashCode;
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [SignInScreen]
class SignInRoute extends PageRouteInfo<void> {
  const SignInRoute({List<PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignInScreen();
    },
  );
}

/// generated route for
/// [SignUpScreen]
class SignUpRoute extends PageRouteInfo<void> {
  const SignUpRoute({List<PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignUpScreen();
    },
  );
}
