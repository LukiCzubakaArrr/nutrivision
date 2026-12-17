import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/app/router/main_shell_scaffold.dart';
import 'package:nutrivision/features/dashboard/presentation/home_screen.dart';
import 'package:nutrivision/features/demo/presentation/demo_shell_screen.dart';
import 'package:nutrivision/features/diary/presentation/diary_screen.dart';
import 'package:nutrivision/features/hydration/presentation/water_screen.dart';
import 'package:nutrivision/features/meal/domain/meal_draft.dart';
import 'package:nutrivision/features/meal/presentation/add_meal_screen.dart';
import 'package:nutrivision/features/meal/presentation/capture_screen.dart';
import 'package:nutrivision/features/meal/presentation/meal_detail_screen.dart';
import 'package:nutrivision/features/meal/presentation/meal_editor_screen.dart';
import 'package:nutrivision/features/onboarding/presentation/onboarding_screen.dart';
import 'package:nutrivision/features/settings/presentation/settings_screen.dart';
import 'package:nutrivision/features/statistics/presentation/stats_screen.dart';
import 'package:nutrivision/features/weight/presentation/weight_screen.dart';

/// Application router configured via Riverpod; starts on /home after onboarding.
final appRouterProvider = Provider<GoRouter>((ref) {
  final initialDone = ref.read(initialAppSettingsProvider).onboardingDone;
  return GoRouter(
    initialLocation: initialDone ? AppRoutes.home : AppRoutes.onboarding,
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.add,
        builder: (context, state) => const AddMealScreen(),
      ),
      GoRoute(
        path: AppRoutes.capture,
        builder: (context, state) {
          final mode = state.uri.queryParameters['mode'] == 'gallery'
              ? CaptureMode.gallery
              : CaptureMode.camera;
          return CaptureScreen(initialMode: mode);
        },
      ),
      GoRoute(
        path: AppRoutes.review,
        builder: (context, state) => MealEditorScreen(
          mealId: state.uri.queryParameters['mealId'],
          initialDraft: state.extra is MealDraft
              ? state.extra as MealDraft
              : null,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.meal}/:id',
        builder: (context, state) =>
            MealDetailScreen(mealId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.water,
        builder: (context, state) => const WaterScreen(),
      ),
      GoRoute(
        path: AppRoutes.weight,
        builder: (context, state) => const WeightScreen(),
      ),
      GoRoute(
        path: AppRoutes.demo,
        builder: (context, state) => const DemoShellScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.diary,
                builder: (context, state) => const DiaryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.stats,
                builder: (context, state) => const StatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
