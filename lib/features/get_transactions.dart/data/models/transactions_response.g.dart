// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionsResponse _$TransactionsResponseFromJson(
  Map<String, dynamic> json,
) => TransactionsResponse(
  transactions: json['transactions'] == null
      ? null
      : TransactionsData.fromJson(json['transactions'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$TransactionsResponseToJson(
  TransactionsResponse instance,
) => <String, dynamic>{
  'transactions': instance.transactions,
  'message': instance.message,
};

TransactionsData _$TransactionsDataFromJson(Map<String, dynamic> json) =>
    TransactionsData(
      sent: (json['sent'] as List<dynamic>?)
          ?.map((e) => TransactionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      received: (json['received'] as List<dynamic>?)
          ?.map((e) => TransactionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      deposit: (json['deposit'] as List<dynamic>?)
          ?.map((e) => TransactionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      withdrawal: (json['withdrawal'] as List<dynamic>?)
          ?.map((e) => TransactionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TransactionsDataToJson(TransactionsData instance) =>
    <String, dynamic>{
      'sent': instance.sent,
      'received': instance.received,
      'deposit': instance.deposit,
      'withdrawal': instance.withdrawal,
    };
