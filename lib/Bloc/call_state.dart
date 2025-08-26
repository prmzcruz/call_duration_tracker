import 'package:equatable/equatable.dart';
import 'package:flutter_dialer_app/model/call_log_model.dart';

class CallState extends Equatable {
  final List<CallLogModel> allLogs;
  final bool isLoading;

  const CallState({this.allLogs = const [], this.isLoading = false});

  CallState copyWith({
    List<CallLogModel>? allLogs,
    bool? isLoading,
  }) {
    return CallState(
      allLogs: allLogs ?? this.allLogs,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [allLogs, isLoading];
}
