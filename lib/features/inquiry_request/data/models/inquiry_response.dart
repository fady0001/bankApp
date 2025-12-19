import 'package:json_annotation/json_annotation.dart';

part 'inquiry_response.g.dart';

@JsonSerializable()
class InquiryResponse {
  final String message;

  InquiryResponse({required this.message});

  factory InquiryResponse.fromJson(Map<String, dynamic> json) =>
      _$InquiryResponseFromJson(json);
}