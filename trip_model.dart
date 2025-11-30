class Trip {
  final String id;
  final String deviceId;
  final double amount;
  final DateTime date;
  final bool isSuccess;

  Trip({
    required this.id,
    required this.deviceId,
    required this.amount,
    required this.date,
    required this.isSuccess,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] ?? '',
      deviceId: json['deviceId'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      date: DateTime.parse(json['date']),
      isSuccess: json['isSuccess'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceId': deviceId,
      'amount': amount,
      'date': date.toIso8601String(),
      'isSuccess': isSuccess,
    };
  }
}