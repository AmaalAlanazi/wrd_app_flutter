part of 'allah_names_bloc.dart';

@immutable
sealed class AllahNamesState {}

final class AllahNamesInitial extends AllahNamesState {}

final class LoadedAllahNamesState extends AllahNamesState {
  final List<NameOfAllah> names;

  LoadedAllahNamesState({required this.names});
}

final class HomeErrorState extends AllahNamesState {}