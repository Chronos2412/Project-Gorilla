import 'package:go_router/go_router.dart';

import '../../features/game/presentation/screens/create_game_screen.dart';
import '../../features/game/presentation/screens/home_screen.dart';
import '../../features/game/presentation/screens/live_game_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/create-game',
      builder: (context, state) => const CreateGameScreen(),
    ),
    GoRoute(
      path: '/live-game',
      builder: (context, state) => const LiveGameScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);