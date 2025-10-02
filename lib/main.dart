import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/core/presentations/app_widget.dart';

void main() {
  runApp(const ProviderScope(child: AppWidget()));
}
