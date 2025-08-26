import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:call_log/call_log.dart';
import 'package:flutter_dialer_app/Bloc/call_event.dart';
import 'package:flutter_dialer_app/Bloc/call_state.dart';
import 'package:flutter_dialer_app/model/call_log_model.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class CallBloc extends Bloc<CallEvent, CallState> {
  CallBloc() : super(const CallState()) {
    on<LoadCallLogs>(_onLoadCallLogs);
    on<MakeCall>(_onMakeCall);
  }

  Future<void> _onLoadCallLogs(
      LoadCallLogs event, Emitter<CallState> emit) async {
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _onMakeCall(MakeCall event, Emitter<CallState> emit) async {
    final Uri telUri = Uri(scheme: "tel", path: event.number);
    await launchUrl(telUri);

    await Future.delayed(const Duration(seconds: 2));

    final permission = await Permission.phone.request();
    if (!permission.isGranted) return;

    final Iterable<CallLogEntry> entries = await CallLog.get();


    final entry = entries.firstWhere(
          (e) => e.number == event.number,
      orElse: () => CallLogEntry(),
    );

    if (entry.number != null) {
      final newLog = CallLogModel(
        phoneNumber: entry.number ?? "Unknown",
        timestamp: DateTime.fromMillisecondsSinceEpoch(entry.timestamp ?? 0),
        duration: Duration(seconds: entry.duration ?? 0),
      );


      final updatedLogs = List<CallLogModel>.from(state.allLogs)..insert(0, newLog);

      emit(state.copyWith(allLogs: updatedLogs, isLoading: false));
    }
  }
}
