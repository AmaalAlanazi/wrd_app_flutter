part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class LoadedCategoryState extends HomeState {
  final List<AzkarCategory> categories;

  LoadedCategoryState({required this.categories});
}

final class LoadedPrayerTimesState extends HomeState {
  final PrayerTime prayerTimes;
  final String nextPrayerName;
  final DateTime nextPrayerTime;

  LoadedPrayerTimesState({
    required this.prayerTimes,
    required this.nextPrayerName,
    required this.nextPrayerTime,
  });
}

final class HomeErrorState extends HomeState {}
