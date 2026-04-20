import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
// Controls the application's theme mode.
// Allows switching between light mode and dark mode.

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.dark);

  void toggleTheme() {
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}
