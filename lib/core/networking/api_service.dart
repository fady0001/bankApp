
import 'package:banking_app/features/get_transactions.dart/data/models/transaction_item_model.dart';
import 'package:banking_app/features/get_transactions.dart/data/models/transactions_response.dart';
import 'package:banking_app/features/inquiry_request/data/models/inquiry_request.dart';
import 'package:banking_app/features/inquiry_request/data/models/inquiry_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import '../../features/login/data/models/login_request.dart';
import '../../features/login/data/models/login_response.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.login)
  Future<LoginResponse> login(
      @Body() LoginRequest loginRequest,
      );


  @GET(ApiConstants.getTransactionsForCustomar)
  Future<TransactionsResponse> getCustomerTransactions();

@POST(ApiConstants.sendInquiry)
  Future<InquiryResponse> sendInquiry(
    @Body() InquiryRequest inquiryRequest,
  );
}
