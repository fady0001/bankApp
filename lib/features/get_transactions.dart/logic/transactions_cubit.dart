import 'package:banking_app/core/notifications/notification_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:banking_app/features/get_transactions.dart/data/repo/get_transactions_repo.dart';
import 'package:banking_app/features/get_transactions.dart/data/models/transaction_item_model.dart';
import 'transactions_state.dart';

class TransactionsCubit extends Cubit<TransactionsState> {
  final TransactionsRepo _transactionsRepo;

  TransactionsCubit(this._transactionsRepo) : super(TransactionsInitial());

  Future<void> getTransactions() async {
    emit(TransactionsLoading());
    try {
      final response = await _transactionsRepo.getTransactions();

      if (response.message != null && response.transactions == null) {
        emit(TransactionsEmpty(response.message!));
      } else if (response.transactions != null) {
        List<TransactionItemModel> allTransactions = [];

        if (response.transactions!.sent != null) {
          allTransactions.addAll(response.transactions!.sent!);
        }
        if (response.transactions!.received != null) {
          allTransactions.addAll(response.transactions!.received!);
        }
        if (response.transactions!.deposit != null) {
          allTransactions.addAll(response.transactions!.deposit!);
        }
        if (response.transactions!.withdrawal != null) {
          allTransactions.addAll(response.transactions!.withdrawal!);
        }

        allTransactions.sort((a, b) {
          DateTime dateA = DateTime.parse(a.date!);
          DateTime dateB = DateTime.parse(b.date!);
          return dateB.compareTo(dateA);
        });

        if (allTransactions.isEmpty) {
          emit(TransactionsEmpty("No transactions found"));
        } else {
          await ConcreteNotificationObservable().saveDeviceTokenAfterLogin();

          emit(TransactionsSuccess(allTransactions));
        }
      }
    } catch (e) {
      emit(TransactionsError(e.toString()));
    }
  }
}
