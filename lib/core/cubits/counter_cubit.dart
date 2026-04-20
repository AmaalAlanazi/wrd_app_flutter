import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Manages the rosary counter logic.
// It increases the counter when the user taps,
// saves the counter value locally using SharedPreferences,
// and restores the saved value when the app starts.
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0) {
    loadCounter();
  }
  Future<void> loadCounter() async {
    final sharedPreference = await SharedPreferences.getInstance();
    final savedCount = sharedPreference.getInt("rosary_count") ?? 0;
    emit(savedCount);
  }

  Future<void> increment() async {
    final sharedPreference = await SharedPreferences.getInstance();
    final addCount = state + 1;

    await sharedPreference.setInt("rosary_count", addCount);
    emit(addCount);
  }

  Future<void> reset() async {
    final sharedPreference = await SharedPreferences.getInstance();

    await sharedPreference.setInt("rosary_count", 0);
    emit(0);
  }
}
