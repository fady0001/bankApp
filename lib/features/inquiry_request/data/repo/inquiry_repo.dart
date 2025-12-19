import 'package:banking_app/core/networking/api_service.dart';
import 'package:banking_app/features/inquiry_request/data/models/inquiry_request.dart';
import 'package:banking_app/features/inquiry_request/data/models/inquiry_response.dart';

class InquiryRepo {
  final ApiService _apiService;

  InquiryRepo(this._apiService);

  Future<InquiryResponse> sendInquiry(InquiryRequest request) async {
    return await _apiService.sendInquiry(request);
  }
}