import '../models/transaction_model.dart';
import '../models/wallet_model.dart';
import '../services/wallet_service.dart';

class WalletRepository {
  final WalletService _walletService;

  WalletRepository(this._walletService);

  Future<WalletModel> getWallet() async {
    return await _walletService.getWallet();
  }

  Future<List<TransactionModel>> getTransactions() async {
    return await _walletService.getTransactions();
  }
}
