import '../models/leaderboard_model.dart';

class LeaderboardRepository {
  Future<List<LeaderboardEntryModel>> getLeaderboard() async {
    return [
      LeaderboardEntryModel(
        rank: 1,
        userId: 'usr_001',
        userName: 'MillionaireKing',
        avatarUrl: '',
        totalScore: 9850,
      ),
      LeaderboardEntryModel(
        rank: 2,
        userId: 'usr_002',
        userName: 'NightQueen',
        avatarUrl: '',
        totalScore: 9420,
      ),
      LeaderboardEntryModel(
        rank: 3,
        userId: 'usr_003',
        userName: 'TriviaMaster',
        avatarUrl: '',
        totalScore: 8900,
      ),
    ];
  }
}
