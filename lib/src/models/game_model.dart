class GameModel {
  final String id;
  final String title;
  final String description;
  final double prizePool;
  final String startTime;
  final String status; // upcoming, live, completed

  GameModel({
    required this.id,
    required this.title,
    required this.description,
    required this.prizePool,
    required this.startTime,
    required this.status,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      prizePool: (json['prize_pool'] as num?)?.toDouble() ?? 0.0,
      startTime: json['start_time'] ?? '',
      status: json['status'] ?? 'upcoming',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'prize_pool': prizePool,
      'start_time': startTime,
      'status': status,
    };
  }
}
