import 'package:json_annotation/json_annotation.dart';

part 'transaction_item_model.g.dart';

@JsonSerializable()
class TransactionItemModel {
  final int? id;
  final String? type;
  final String? amount;
  final String? date;

  TransactionItemModel({
    this.id,
    this.type,
    this.amount,
    this.date,
  });

  factory TransactionItemModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionItemModelFromJson(json);
      
  Map<String, dynamic> toJson() => _$TransactionItemModelToJson(this);
}