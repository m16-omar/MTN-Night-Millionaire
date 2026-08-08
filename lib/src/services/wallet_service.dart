import '../models/transaction_model.dart';
import '../models/wallet_model.dart';
import 'api_service.dart';

class WalletService {
  final ApiService _apiService;

  WalletService(this._apiService);

  ApiService get apiService => _apiService;

  Future<WalletModel> getWallet() async {
    return WalletModel(
      id: 'wlt_999',
      balance: 150000.0,
      currency: 'NGN',
    );
  }

  Future<List<TransactionModel>> getTransactions() async {
    return [
      TransactionModel(
        id: 'tx_001',
        type: 'prize',
        amount: 50000.0,
        timestamp: '2026-08-07 21:30',
        status: 'completed',
      ),
      TransactionModel(
        id: 'tx_002',
        type: 'withdrawal',
        amount: 20000.0,
        timestamp: '2026-08-06 14:10',
        status: 'completed',
      ),
    ];
  }
}
