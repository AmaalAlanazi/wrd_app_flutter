part of 'qibla_bloc.dart';

@immutable
sealed class QiblaState {}

final class QiblaInitial extends QiblaState {}

// abstract class QiblaState {}


class QiblaLoadingState extends QiblaState {}

class QiblaLoadedState extends QiblaState {
  final double qiblaAngle;

  QiblaLoadedState(this.qiblaAngle);
}

class QiblaErrorState extends QiblaState {
  final String message;

  QiblaErrorState(this.message);
}