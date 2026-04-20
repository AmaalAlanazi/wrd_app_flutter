import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:meta/meta.dart';

part 'qibla_event.dart';
part 'qibla_state.dart';

// Handles the logic for retrieving and updating the Qibla direction.
// It listens to the device compass using flutter_qiblah
// and emits the Qibla angle to update the UI.

class QiblaBloc extends Bloc<QiblaEvent, QiblaState> {
  StreamSubscription<QiblahDirection>? _subscription;
  QiblaBloc() : super(QiblaInitial()) {
    on<StartQiblaStream>((event, emit) async {
      emit(QiblaLoadingState());

      try {
        _subscription?.cancel();

        _subscription = FlutterQiblah.qiblahStream.listen((direction) {
          add(_QiblaUpdate(direction.qiblah));
        });
      } catch (e) {
        emit(QiblaErrorState("فشل في الحصول على إتجاه القبلة"));
      }
    });

    on<_QiblaUpdate>((event, emit) {
      emit(QiblaLoadedState(event.angle));
    });
  }
  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}

class _QiblaUpdate extends QiblaEvent {
  final double angle;

  _QiblaUpdate(this.angle);
}
