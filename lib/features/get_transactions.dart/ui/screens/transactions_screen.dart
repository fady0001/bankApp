import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:banking_app/features/get_transactions.dart/logic/transactions_cubit.dart';
import 'package:banking_app/features/get_transactions.dart/logic/transactions_state.dart';
import 'package:banking_app/features/get_transactions.dart/data/models/transaction_item_model.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TransactionsCubit>().getTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text("My Transactions")),
      body: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (context, state) {
          if (state is TransactionsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TransactionsError) {
            return Center(child: Text(state.error, style: const TextStyle(color: Colors.red)));
          } else if (state is TransactionsEmpty) {
            return Center(child: Text(state.message));
          } else if (state is TransactionsSuccess) {
            return ListView.separated(
              itemCount: state.transactions.length,
              separatorBuilder: (context, index) => const Divider(),
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                return _buildTransactionItem(state.transactions[index]);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildTransactionItem(TransactionItemModel item) {
    // تحديد لون وأيقونة بناءً على النوع
    Color amountColor = Colors.black;
    IconData icon = Icons.monetization_on;
    
    // يمكنك تحسين المنطق هنا بناء على الـ type القادم من الباك إند
    if (item.type == 'deposit' || item.type == 'received') {
      amountColor = Colors.green;
      icon = Icons.arrow_downward;
    } else if (item.type == 'withdrawal' || item.type == 'transfer') { // assuming transfer is sent
      amountColor = Colors.red;
      icon = Icons.arrow_upward;
    }

    // تنسيق التاريخ
    String formattedDate = item.date?.split('T')[0] ?? '';

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey.shade200,
        child: Icon(icon, color: amountColor),
      ),
      title: Text(item.type?.toUpperCase() ?? "UNKNOWN"),
      subtitle: Text(formattedDate),
      trailing: Text(
        "${item.amount} SYP",
        style: TextStyle(
          color: amountColor,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}