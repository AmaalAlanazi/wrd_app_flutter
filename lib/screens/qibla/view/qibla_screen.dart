import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/themes/theme_app.dart';

import '../bloc/qibla_bloc.dart';

// Displays the direction of the Qibla using the device compass.
// The arrow rotates based on the Qibla angle received from QiblaBloc.

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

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
          title: const Text("إتجاه القبلة"),
          actions: [
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
          ],
        ),

        body: BlocBuilder<QiblaBloc, QiblaState>(
          builder: (context, state) {
            if (state is QiblaLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is QiblaLoadedState) {
              return Center(
                child: Transform.rotate(
                  angle: state.qiblaAngle * (pi / 180),
                  child: const Icon(Icons.navigation, size: 200),
                ),
              );
            }

            if (state is QiblaErrorState) {
              return Center(child: Text(state.message));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
