part of 'adhkar_bloc.dart';

@immutable
sealed class AdhkarState {}

final class AdhkarInitial extends AdhkarState {}

final class LoadDataAdhkarState extends AdhkarState {
  final List<AzkarItem> adhkar;
  final int currentIndex;
  final int counter;

  LoadDataAdhkarState({
    required this.adhkar,
    required this.currentIndex,
    required this.counter,
  });
}

final class AdhkarFinishedState extends AdhkarState {}
