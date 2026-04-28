import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/core/router/capability_guard.dart';
import 'package:speakup/core/router/go_router_refresh_stream.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';
import 'package:speakup/domain/services/capability_service.dart';
import 'package:speakup/features/access_denied/presentation/access_denied_screen.dart';
import 'package:speakup/features/advanced_search/presentation/advanced_search_screen.dart';
import 'package:speakup/features/home/presentation/home_screen.dart';
import 'package:speakup/features/organizer_team/presentation/organizer_team_screen.dart';
import 'package:speakup/features/requests/presentation/requests_screen.dart';
import 'package:speakup/features/support/presentation/support_screen.dart';
import 'package:speakup/features/upgrade/presentation/upgrade_screen.dart';

GoRouter buildAppRouter({
  required ProfileRepository profileRepository,
  required CapabilityService capabilityService,
}) {
  final CapabilityGuard guard = CapabilityGuard(
    profileRepository: profileRepository,
    capabilityService: capabilityService,
  );

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: GoRouterRefreshStream(profileRepository.profileStream),
    redirect: guard.redirect,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (BuildContext context, GoRouterState state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.requests,
        pageBuilder: (BuildContext context, GoRouterState state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const RequestsScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.support,
        pageBuilder: (BuildContext context, GoRouterState state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const SupportScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.advancedSearch,
        pageBuilder: (BuildContext context, GoRouterState state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const AdvancedSearchScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.organizerTeam,
        pageBuilder: (BuildContext context, GoRouterState state) => CupertinoPage<void>(
          key: state.pageKey,
          child: const OrganizerTeamScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.accessDenied,
        pageBuilder: (BuildContext context, GoRouterState state) {
          final String capabilityName = state.uri.queryParameters['capability'] ?? '';
          final String? from = state.uri.queryParameters['from'];
          final Capability capability = Capability.values.firstWhere(
            (Capability c) => c.name == capabilityName,
            orElse: () => Capability.viewRequests,
          );
          return CupertinoPage<void>(
            key: state.pageKey,
            child: AccessDeniedScreen(
              capability: capability,
              from: from,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.upgrade,
        pageBuilder: (BuildContext context, GoRouterState state) {
          final String? from = state.uri.queryParameters['from'];
          return CupertinoPage<void>(
            key: state.pageKey,
            child: UpgradeScreen(from: from),
          );
        },
      ),
    ],
  );
}
