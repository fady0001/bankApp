import 'package:banking_app/core/networking/api_service.dart';
import 'package:banking_app/features/get_transactions.dart/data/models/transactions_response.dart';

class TransactionsRepo {
  final ApiService _apiService;

  TransactionsRepo(this._apiService);

  Future<TransactionsResponse> getTransactions() async {
    try {
      return await _apiService.getCustomerTransactions();
    } catch (error) {
      rethrow; 
    }
  }
}