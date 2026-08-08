import '../models/game_model.dart';
import 'api_service.dart';

class GameService {
  final ApiService _apiService;

  GameService(this._apiService);

  ApiService get apiService => _apiService;

  Future<List<GameModel>> getLiveAndUpcomingGames() async {
    return [
      GameModel(
        id: 'gm_101',
        title: 'Night Millionaire Showdown',
        description: 'Answer 10 trivia questions to win your share of N1,000,000!',
        prizePool: 1000000.0,
        startTime: 'Tonight, 9:00 PM',
        status: 'upcoming',
      ),
      GameModel(
        id: 'gm_102',
        title: 'Midnight Speed Quiz',
        description: 'Fastest fingers win big cash prizes.',
        prizePool: 250000.0,
        startTime: 'Live Now',
        status: 'live',
      ),
    ];
  }
}
