class CallLogModel {
  final String phoneNumber;
  final DateTime timestamp;
  final Duration duration;

  CallLogModel({
    required this.phoneNumber,
    required this.timestamp,
    required this.duration,
  });
}
