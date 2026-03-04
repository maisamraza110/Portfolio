import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/routing/app_router.dart';

void main() => runApp(const ProviderScope(child: DriverApp()));

class DriverApp extends ConsumerWidget {
  const DriverApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(routerConfig: ref.watch(appRouterProvider));
}
