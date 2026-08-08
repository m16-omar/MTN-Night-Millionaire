class RewardModel {
  final String id;
  final String title;
  final String description;
  final double valueAmount;
  final String dateEarned;

  RewardModel({
    required this.id,
    required this.title,
    required this.description,
    required this.valueAmount,
    required this.dateEarned,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      valueAmount: (json['value_amount'] as num?)?.toDouble() ?? 0.0,
      dateEarned: json['date_earned'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'value_amount': valueAmount,
      'date_earned': dateEarned,
    };
  }
}
