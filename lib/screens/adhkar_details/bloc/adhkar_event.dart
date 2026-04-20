part of 'adhkar_bloc.dart';

@immutable
sealed class AdhkarEvent {}

final class LoadDhkarEvent extends AdhkarEvent {
  final int idCategory;

  LoadDhkarEvent({required this.idCategory});
}

class DecreaseCounterEvent extends AdhkarEvent {}
