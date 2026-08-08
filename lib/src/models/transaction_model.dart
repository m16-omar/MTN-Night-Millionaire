class TransactionModel {
  final String id;
  final String type; // deposit, withdrawal, prize
  final double amount;
  final String timestamp;
  final String status;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.timestamp,
    required this.status,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      timestamp: json['timestamp'] ?? '',
      status: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'timestamp': timestamp,
      'status': status,
    };
  }
}
