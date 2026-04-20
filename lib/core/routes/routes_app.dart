import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wrd_app/core/cubits/counter_cubit.dart';
import 'package:wrd_app/core/routes/route_keys.dart';
import 'package:wrd_app/screens/adhkar_details/adhkar_details_screen.dart';
import 'package:wrd_app/screens/adhkar_details/bloc/adhkar_bloc.dart';
import 'package:wrd_app/screens/allah_names/bloc/allah_names_bloc.dart';
import 'package:wrd_app/screens/allah_names/view/allah_names_screen.dart';
import 'package:wrd_app/screens/home/bloc/home_bloc.dart';
import 'package:wrd_app/screens/home/view/home_screen.dart';
import 'package:wrd_app/screens/home_tab_screen.dart';
import 'package:wrd_app/screens/qibla/bloc/qibla_bloc.dart';
import 'package:wrd_app/screens/qibla/view/qibla_screen.dart';
import 'package:wrd_app/screens/rosary/view/rosary_screen.dart';
import 'package:wrd_app/screens/time/view/prayer_times_screen.dart';

// Defines all application routes using GoRouter.
// Handles navigation between screens and provides the required blocs
// for each screen when navigating.

class RoutesApp {
  RoutesApp._();

  static final routes = GoRouter(
    initialLocation: RouteKeys.homeScreen,
    routes: [
      /// Prayer Times Screen
      GoRoute(
        path: RouteKeys.prayerTimesScreen,
        name: RouteKeys.prayerTimesScreen,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;

          return PrayerTimesScreen(
            prayerTimes: data["prayerTimes"],
            nextPrayerName: data["nextPrayerName"],
            nextPrayerTime: data["nextPrayerTime"],
          );
        },
      ),

      /// Adhkar Details

      /// Main Tabs
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return HomeTabScreen(navigationShell: navigationShell);
        },
        branches: [
          /// Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteKeys.homeScreen,
                name: RouteKeys.homeScreen,
                builder: (context, state) {
                  return BlocProvider(
                    create: (_) => HomeBloc()
                      ..add(LoadedCategoryEvent())
                      ..add(LoadPrayerTimesEvent()),
                    child: const HomeScreen(),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteKeys.adhkarDetailsScreen,
                name: RouteKeys.adhkarDetailsScreen,
                builder: (context, state) {
                  final idCategory = state.extra as int? ?? 1;

                  return BlocProvider(
                    create: (_) =>
                        AdhkarBloc()
                          ..add(LoadDhkarEvent(idCategory: idCategory)),

                    child: AdhkarDetailsScreen(idCategory: idCategory),
                  );
                },
              ),
            ],
          ),

          /// Rosary
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteKeys.rosaryScreen,
                name: RouteKeys.rosaryScreen,
                builder: (context, state) {
                  return BlocProvider(
                    create: (_) => CounterCubit(),
                    child: const RosaryScreen(),
                  );
                },
              ),
            ],
          ),

          /// Allah Names
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteKeys.allahNamesScreen,
                name: RouteKeys.allahNamesScreen,
                builder: (context, state) {
                  return BlocProvider(
                    create: (_) => AllahNamesBloc(),
                    child: const AllahNamesScreen(),
                  );
                },
              ),
            ],
          ),

          /// Qibla
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteKeys.qiblaScreen,
                name: RouteKeys.qiblaScreen,
                builder: (context, state) {
                  return BlocProvider(
                    create: (_) => QiblaBloc()..add(StartQiblaStream()),
                    child: QiblaScreen(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
