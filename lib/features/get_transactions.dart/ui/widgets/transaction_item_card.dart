// import 'package:flutter/material.dart';
// import '../../data/models/transaction_item_model.dart';

// class TransactionItemCard extends StatelessWidget {
//   final TransactionItemModel transaction;
//   final Color iconColor;
//   final IconData icon;

//   const TransactionItemCard({
//     super.key,
//     required this.transaction,
//     required this.iconColor,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: iconColor.withOpacity(0.1),
//           child: Icon(icon, color: iconColor),
//         ),
//         title: Text(
//           transaction.type.toUpperCase(),
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
//         ),
//         subtitle: Text(
//           transaction.date.split('T')[0], // Show only date part
//           style: const TextStyle(color: Colors.grey, fontSize: 12),
//         ),
//         trailing: Text(
//           "${transaction.amount}",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//             color: iconColor,
//           ),
//         ),
//       ),
//     );
//   }
// }