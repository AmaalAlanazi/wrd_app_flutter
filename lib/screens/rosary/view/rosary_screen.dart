import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrd_app/core/cubits/counter_cubit.dart';
import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/themes/theme_app.dart';

// A digital rosary screen that allows users to count tasbeeh.
// The counter increases when the user taps the screen
// and displays the progress using a circular indicator.
// The counter value is managed by CounterCubit.

class RosaryScreen extends StatelessWidget {
  const RosaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: Theme.of(context).brightness == Brightness.dark
            ? AppTheme.darkGradient
            : AppTheme.lightGradient,
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text("المسبحة"),
          actions: [
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
          ],
        ),
        body: SafeArea(
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();

              context.read<CounterCubit>().increment();
            },

            child: Column(
              mainAxisAlignment: .center,
              children: [
                BlocBuilder<CounterCubit, int>(
                  builder: (context, count) {
                    double progress = (count % 100) / 100;

                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 200,
                          height: 200,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            color: Theme.of(context).colorScheme.onSurface,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.onSecondary,
                          ),
                        ),

                        Text(
                          "$count",
                          style: const TextStyle(
                            fontSize: 80,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: .spaceAround,
                  crossAxisAlignment: .center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<CounterCubit>().increment();
                      },
                      child: Icon(  
                        Icons.add,
                        size: 32,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CounterCubit>().reset();
                      },
                      child: Icon(  
                        Icons.refresh,
                        size: 32,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
