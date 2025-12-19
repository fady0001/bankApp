import 'package:banking_app/core/networking/api_service.dart';
import 'package:banking_app/features/get_transactions.dart/data/models/transactions_response.dart';
import 'package:dio/dio.dart';

class TransactionsRepo {
  final ApiService _apiService;

  TransactionsRepo(this._apiService);

  Future<TransactionsResponse> getTransactions() async {
    try {
      // الـ DioFactory يجب أن يضيف الـ Token تلقائياً في الـ Header
      return await _apiService.getCustomerTransactions();
    } catch (error) {
      // يمكنك هنا معالجة الأخطاء وإرجاع Custom Error Model إذا رغبت
      rethrow; 
    }
  }
}