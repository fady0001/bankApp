import '../data/models/transaction_item_model.dart';

abstract class TransactionsState {}

class TransactionsInitial extends TransactionsState {}
class TransactionsLoading extends TransactionsState {}
class TransactionsSuccess extends TransactionsState {
  final List<TransactionItemModel> transactions;
  TransactionsSuccess(this.transactions);
}
class TransactionsError extends TransactionsState {
  final String error;
  TransactionsError(this.error);
}
class TransactionsEmpty extends TransactionsState {
  final String message;
  TransactionsEmpty(this.message);
}