import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:muslim_data_flutter/muslim_data_flutter.dart';

part 'adhkar_event.dart';
part 'adhkar_state.dart';

// Manages the adhkar logic in the adhkar details screen.
// It loads adhkar based on the selected category,
// controls the counter for each dhikr,
// and moves to the next dhikr when the counter finishes.
class AdhkarBloc extends Bloc<AdhkarEvent, AdhkarState> {
  final muslimRepo = MuslimRepository();

  List<AzkarItem> adhkar = [];
  int currentIndex = 0;
  int counter = 0;

  AdhkarBloc() : super(AdhkarInitial()) {
    on<LoadDhkarEvent>((event, emit) async {
      adhkar = await muslimRepo.getAzkarItems(
        chapterId: event.idCategory,
        language: Language.ar,
      );

      currentIndex = 0;

      if (adhkar.isNotEmpty) {
        counter = 3;
      }

      emit(
        LoadDataAdhkarState(
          adhkar: adhkar,
          currentIndex: currentIndex,
          counter: counter,
        ),
      );
    });

    on<DecreaseCounterEvent>((event, emit) {
      if (counter > 1) {
        counter--;

        emit(
          LoadDataAdhkarState(
            adhkar: adhkar,
            currentIndex: currentIndex,
            counter: counter,
          ),
        );
      } else {
        if (currentIndex < adhkar.length - 1) {
          currentIndex++;

          counter = 3;

          emit(
            LoadDataAdhkarState(
              adhkar: adhkar,
              currentIndex: currentIndex,
              counter: counter,
            ),
          );
        } else {
          emit(AdhkarFinishedState());
        }
      }
    });
  }
}
