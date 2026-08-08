import '../models/reward_model.dart';
import 'api_service.dart';

class RewardService {
  final ApiService _apiService;

  RewardService(this._apiService);

  ApiService get apiService => _apiService;

  Future<List<RewardModel>> getRewards() async {
    return [
      RewardModel(
        id: 'rw_01',
        title: 'Weekly Champion Bonus',
        description: 'Placed Top 3 in Weekly Trivia Showdown',
        valueAmount: 100000.0,
        dateEarned: '2026-08-01',
      ),
      RewardModel(
        id: 'rw_02',
        title: 'Perfect Score Streak',
        description: 'Answered 10/10 questions correctly',
        valueAmount: 25000.0,
        dateEarned: '2026-08-05',
      ),
    ];
  }
}
