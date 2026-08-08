import '../models/game_model.dart';
import '../services/game_service.dart';

class GameRepository {
  final GameService _gameService;

  GameRepository(this._gameService);

  Future<List<GameModel>> getGames() async {
    return await _gameService.getLiveAndUpcomingGames();
  }
}
