import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/routes/route_keys.dart';
import 'package:wrd_app/core/themes/theme_app.dart';
import 'package:wrd_app/screens/home/bloc/home_bloc.dart';
import 'package:wrd_app/screens/time/widgets/next_prayer_card.dart';

// The main screen of the application.
// It displays the next prayer card and the list of adhkar categories.
// Users can navigate to prayer times or adhkar details from this screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: Theme.of(context).brightness == Brightness.dark
            ? AppTheme.darkGradient
            : AppTheme.lightGradient,
      ),

      child: Scaffold(
        backgroundColor: Colors.transparent,

        appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: () {
                context.read<HomeBloc>().add(DetectLocationEvent());
              },
            ),
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
          ],
        ),

        body: SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) =>
                        current is LoadedPrayerTimesState,

                    builder: (context, state) {
                      if (state is LoadedPrayerTimesState) {
                        final remaining = state.nextPrayerTime.difference(
                          DateTime.now(),
                        );

                        return SizedBox(
                          height: 180,

                          child: GestureDetector(
                            onTap: () {
                              context.pushNamed(
                                RouteKeys.prayerTimesScreen,
                                extra: {
                                  "prayerTimes": state.prayerTimes,
                                  "nextPrayerName": state.nextPrayerName,
                                  "nextPrayerTime": state.nextPrayerTime,
                                },
                              );
                            },

                            child: NextPrayerCard(
                              prayerName: state.nextPrayerName,
                              remaining: remaining,
                            ),
                          ),
                        );
                      }

                      return const SizedBox(
                        height: 180,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: BlocBuilder<HomeBloc, HomeState>(
                      buildWhen: (previous, current) =>
                          current is LoadedCategoryState,

                      builder: (context, state) {
                        if (state is LoadedCategoryState) {
                          return ListView.builder(
                            itemCount: state.categories.length,

                            itemBuilder: (context, index) {
                              final category = state.categories[index];

                              return InkWell(
                                onTap: () {
                                  context.pushNamed(
                                    RouteKeys.adhkarDetailsScreen,
                                    extra: category.id,
                                  );
                                },

                                child: Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  child: ListTile(title: Text(category.name)),
                                ),
                              );
                            },
                          );
                        }

                        return const Center(child: CircularProgressIndicator());
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
