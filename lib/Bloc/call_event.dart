import 'package:equatable/equatable.dart';

abstract class CallEvent extends Equatable {
  const CallEvent();
  @override
  List<Object?> get props => [];
}

class LoadCallLogs extends CallEvent {}

class MakeCall extends CallEvent {
  final String number;
  const MakeCall(this.number);
  @override
  List<Object?> get props => [number];
}
