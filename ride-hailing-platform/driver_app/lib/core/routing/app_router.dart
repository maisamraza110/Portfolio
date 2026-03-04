import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/driver/presentation/driver_home_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) => GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const DriverLoginScreen()),
    GoRoute(path: '/home', builder: (_, __) => const DriverHomeScreen()),
  ],
));
