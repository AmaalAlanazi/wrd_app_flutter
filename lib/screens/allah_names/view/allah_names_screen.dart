import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/themes/theme_app.dart';
import 'package:wrd_app/screens/allah_names/bloc/allah_names_bloc.dart';
import 'package:wrd_app/screens/home/bloc/home_bloc.dart';

// Displays the 99 Names of Allah in a grid layout.
// The names are loaded using AllahNamesBloc
// and displayed inside cards.
class AllahNamesScreen extends StatelessWidget {
  const AllahNamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<AllahNamesBloc>().add(LoadedAllahNamesEvent());

    return Container(
      decoration: BoxDecoration(
        gradient: Theme.of(context).brightness == Brightness.dark
            ? AppTheme.darkGradient
            : AppTheme.lightGradient,
      ),
      child: Scaffold(
        appBar: AppBar(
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
          child: BlocBuilder<AllahNamesBloc, AllahNamesState>(
            builder: (context, state) {
              if (state is HomeInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is LoadedAllahNamesState) {
                return GridView.builder(
                  shrinkWrap: true,
                  itemCount: state.names.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemBuilder: (context, index) {
                    return Card(
                      child: Center(
                        child: Text(
                          state.names[index].name,
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    );
                  },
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
