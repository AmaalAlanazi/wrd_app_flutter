import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_data_flutter/muslim_data_flutter.dart';
import 'package:wrd_app/screens/time/widgets/prayer_helper.dart';
import 'package:wrd_app/core/services/location_service.dart';

part 'home_event.dart';
part 'home_state.dart';

// Handles the business logic for the home screen.
// Responsible for loading adhkar categories, fetching prayer times,
// detecting the user's location, and updating the next prayer countdown.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final muslimRepo = MuslimRepository();
  Timer? timer;

  HomeBloc() : super(HomeInitial()) {
    on<LoadedCategoryEvent>((event, emit) async {
      final categories = await muslimRepo.getAzkarCategories(
        language: Language.ar,
      );

      emit(LoadedCategoryState(categories: categories));
    });

    on<LoadPrayerTimesEvent>((event, emit) async {
      try {
        final location = await muslimRepo.searchLocations(
          locationName: 'Riyadh',
        );

        final prayerTime = await muslimRepo.getPrayerTimes(
          location: location[0],
          date: DateTime.now(),
          attribute: PrayerAttribute(),
        );

        final nextPrayer = PrayerHelper.getNextPrayer(prayerTime!);

        emit(
          LoadedPrayerTimesState(
            prayerTimes: prayerTime,
            nextPrayerName: nextPrayer.key,
            nextPrayerTime: nextPrayer.value,
          ),
        );

        timer?.cancel();

        timer = Timer.periodic(
          const Duration(seconds: 1),
          (_) => add(TickEvent()),
        );
      } catch (e) {
        emit(HomeErrorState());
      }
    });

    on<TickEvent>((event, emit) {
      if (state is LoadedPrayerTimesState) {
        final current = state as LoadedPrayerTimesState;

        emit(
          LoadedPrayerTimesState(
            prayerTimes: current.prayerTimes,
            nextPrayerName: current.nextPrayerName,
            nextPrayerTime: current.nextPrayerTime,
          ),
        );
      }
    });

    on<DetectLocationEvent>((event, emit) async {
      try {
        final position = await LocationService.getCurrentLocation();

        final location = await muslimRepo.reverseGeocoder(
          latitude: position.latitude,
          longitude: position.longitude,
        );

        final prayerTime = await muslimRepo.getPrayerTimes(
          location: location!,
          date: DateTime.now(),
          attribute: PrayerAttribute(),
        );

        final nextPrayer = PrayerHelper.getNextPrayer(prayerTime!);

        emit(
          LoadedPrayerTimesState(
            prayerTimes: prayerTime,
            nextPrayerName: nextPrayer.key,
            nextPrayerTime: nextPrayer.value,
          ),
        );
      } catch (e) {
        emit(HomeErrorState());
      }
    });
  }
}
