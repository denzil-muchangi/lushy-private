class TransactionModel {
  final String id;
  final String fromUid;
  final String toUid;
  final int amount;
  final String type; // 'gift', 'purchase', 'withdrawal'
  final DateTime timestamp;

  TransactionModel({
    required this.id,
    required this.fromUid,
    required this.toUid,
    required this.amount,
    required this.type,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'fromUid': fromUid,
      'toUid': toUid,
      'amount': amount,
      'type': type,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
