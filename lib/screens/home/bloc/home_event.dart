part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class LoadedCategoryEvent extends HomeEvent {}

class LoadPrayerTimesEvent extends HomeEvent {}

class TickEvent extends HomeEvent {}

class DetectLocationEvent extends HomeEvent {}
