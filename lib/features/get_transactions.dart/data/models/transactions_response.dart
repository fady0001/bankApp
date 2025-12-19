import 'package:json_annotation/json_annotation.dart';
import 'transaction_item_model.dart';

part 'transactions_response.g.dart';

@JsonSerializable()
class TransactionsResponse {
  final TransactionsData? transactions;
  final String? message;

  TransactionsResponse({this.transactions, this.message});

  factory TransactionsResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionsResponseFromJson(json);
}

@JsonSerializable()
class TransactionsData {
  final List<TransactionItemModel>? sent;
  final List<TransactionItemModel>? received;
  final List<TransactionItemModel>? deposit;
  final List<TransactionItemModel>? withdrawal;

  TransactionsData({
    this.sent,
    this.received,
    this.deposit,
    this.withdrawal,
  });

  factory TransactionsData.fromJson(Map<String, dynamic> json) =>
      _$TransactionsDataFromJson(json);
}