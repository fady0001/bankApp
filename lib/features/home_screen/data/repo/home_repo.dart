// import 'package:banking_app/features/get_transactions.dart/data/models/transaction_item_model.dart';

// import '../../../../core/networking/api_error_handler.dart';
// import '../../../../core/networking/api_result.dart';
// import '../../../../core/networking/api_service.dart';

// class HomeRepo {
//   final ApiService _apiService;

//   HomeRepo(this._apiService);

//   Future<ApiResult<List<TransactionItemModel>>> getTransactions() async {
//     try {
//       final response = await _apiService.getCustomerTransactions();
//       return ApiResult.success(response as List<TransactionItemModel>);
//     } catch (error) {
//       return ApiResult.failure(ApiErrorHandler.handle(error));
//     }
//   }
// }