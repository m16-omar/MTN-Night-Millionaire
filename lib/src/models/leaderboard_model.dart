class LeaderboardEntryModel {
  final int rank;
  final String userId;
  final String userName;
  final String avatarUrl;
  final int totalScore;

  LeaderboardEntryModel({
    required this.rank,
    required this.userId,
    required this.userName,
    required this.avatarUrl,
    required this.totalScore,
  });

  factory LeaderboardEntryModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntryModel(
      rank: json['rank'] ?? 0,
      userId: json['user_id'] ?? '',
      userName: json['user_name'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      totalScore: json['total_score'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rank': rank,
      'user_id': userId,
      'user_name': userName,
      'avatar_url': avatarUrl,
      'total_score': totalScore,
    };
  }
}
