import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_data_flutter/muslim_data_flutter.dart';

part 'allah_names_event.dart';
part 'allah_names_state.dart';

// Handles loading the Names of Allah.
// It retrieves the names from MuslimRepository
// and sends them to the UI through states.

class AllahNamesBloc extends Bloc<AllahNamesEvent, AllahNamesState> {
  final repo = MuslimRepository();
  AllahNamesBloc() : super(AllahNamesInitial()) {
    on<LoadedAllahNamesEvent>((event, emit) async {
      final List<NameOfAllah> names = await repo.getNames();
      emit(LoadedAllahNamesState(names: names));
    });
  }
}
