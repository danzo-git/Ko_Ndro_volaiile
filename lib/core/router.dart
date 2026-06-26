import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/connexion_screen.dart';
import '../features/auth/screens/inscription_screen.dart';
import '../features/accueil/screens/accueil_screen.dart';
import '../features/catalogue/screens/catalogue_screen.dart';
import '../features/panier/screens/panier_screen.dart';
import '../features/profil/screens/profil_screen.dart';
import '../shared/widgets/scaffold_avec_navigation.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/accueil',
  routes: [
    // ── Routes auth (hors navigation basse) ──────────────────────
    GoRoute(
      path: SplashScreen.routePath,
      name: SplashScreen.routeName,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: ConnexionScreen.routePath,
      name: ConnexionScreen.routeName,
      builder: (context, state) => const ConnexionScreen(),
    ),
    GoRoute(
      path: InscriptionScreen.routePath,
      name: InscriptionScreen.routeName,
      builder: (context, state) => const InscriptionScreen(),
    ),

    // ── Shell avec navigation basse ──────────────────────────────
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldAvecNavigation(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/accueil',
              name: 'accueil',
              builder: (context, state) => const AccueilScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/catalogue',
              name: 'catalogue',
              builder: (context, state) => const CatalogueScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/panier',
              name: 'panier',
              builder: (context, state) => const PanierScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profil',
              name: 'profil',
              builder: (context, state) => const ProfilScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);