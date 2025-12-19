// import 'package:banking_app/features/get_transactions.dart/data/models/transaction_item_model.dart';
// import 'package:banking_app/features/get_transactions.dart/logic/transactions_cubit.dart';
// import 'package:banking_app/features/get_transactions.dart/logic/transactions_state.dart';
// import 'package:banking_app/features/get_transactions.dart/ui/widgets/transaction_item_card.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class TransactionsTabScreen extends StatefulWidget {
//   const TransactionsTabScreen({super.key});

//   @override
//   State<TransactionsTabScreen> createState() => _TransactionsTabScreenState();
// }

// class _TransactionsTabScreenState extends State<TransactionsTabScreen> with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     context.read<TransactionsCubit>().getTransactions();
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Tabs Header
//         Container(
//           color: Colors.white,
//           child: TabBar(
//             controller._tabController,
//             labelColor: Theme.of(context).primaryColor,
//             unselectedLabelColor: Colors.grey,
//             indicatorColor: Theme.of(context).primaryColor,
//             isScrollable: true, // Scrollable if tabs don't fit
//             tabs: const [
//               Tab(text: "Deposits"),
//               Tab(text: "Withdrawals"),
//               Tab(text: "Sent"),
//               Tab(text: "Received"),
//             ],
//           ),
//         ),
        
//         // Tab Views
//         Expanded(
//           child: BlocBuilder<TransactionsCubit, TransactionsState>(
//             builder: (context, state) {
//               return state.when(
//                 initial: () => const SizedBox.shrink(),
//                 loading: () => const Center(child: CircularProgressIndicator()),
//                 error: (error) => Center(child: Text(error.message ?? "Error loading transactions")),
//                 success: (data) {
//                   if (data.transactions == null) {
//                     return Center(child: Text(data.message ?? "No transactions yet"));
//                   }
                  
//                   final t = data.transactions!;
                  
//                   return TabBarView(
//                     controller: _tabController,
//                     children: [
//                       _buildList(t.deposit, Colors.green, Icons.arrow_downward),
//                       _buildList(t.withdrawal, Colors.red, Icons.arrow_upward),
//                       _buildList(t.sent, Colors.orange, Icons.outbound),
//                       _buildList(t.received, Colors.blue, Icons.call_received),
//                     ],
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildList(List<TransactionItemModel>? list, Color color, IconData icon) {
//     if (list == null || list.isEmpty) {
//       return const Center(child: Text("No transactions in this category"));
//     }
//     return RefreshIndicator(
//       onRefresh: () async {
//         context.read<TransactionsCubit>().getTransactions();
//       },
//       child: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: list.length,
//         itemBuilder: (context, index) {
//           return TransactionItemCard(
//             transaction: list[index],
//             iconColor: color,
//             icon: icon,
//           );
//         },
//       ),
//     );
//   }
// }