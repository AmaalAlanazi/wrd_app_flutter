import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/themes/theme_app.dart';
import 'package:wrd_app/screens/adhkar_details/bloc/adhkar_bloc.dart';

class AdhkarDetailsScreen extends StatelessWidget {
  final int idCategory;

  const AdhkarDetailsScreen({super.key, required this.idCategory});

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
          title: const Text("الأذكار"),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
          ],
        ),
        body: BlocListener<AdhkarBloc, AdhkarState>(
          listener: (context, state) {
            if (state is AdhkarFinishedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("انتهت الأذكار الحالية")),
              );
            }
          },
          child: BlocBuilder<AdhkarBloc, AdhkarState>(
            builder: (context, state) {
              if (state is AdhkarInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is LoadDataAdhkarState) {
                if (state.adhkar.isEmpty) {
                  return const Center(child: Text("لا توجد أذكار"));
                }

                final dhkar = state.adhkar[state.currentIndex];

                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: GestureDetector(
                        onTap: () {
                          context.read<AdhkarBloc>().add(
                            DecreaseCounterEvent(),
                          );
                        },
                        child: Card(
                          elevation: 10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Text(
                                      dhkar.item,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        height: 2,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary.withAlpha(180),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "${state.counter}",
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                const Text(
                                  "اضغط للتسبيح",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
