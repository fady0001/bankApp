import 'package:banking_app/features/get_transactions.dart/logic/transactions_cubit.dart';
import 'package:banking_app/features/get_transactions.dart/ui/transactions_screen.dart';
import 'package:banking_app/features/inquiry_request/logic/inquiry_cubit.dart';
import 'package:banking_app/features/inquiry_request/ui/send_inquiry_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:banking_app/core/networking/api_constants.dart';
import '../../core/di/dependency_injection.dart';
import '../../core/helpers/constants.dart';
import '../../core/helpers/sharedpreference.dart';
import '../../core/routing/routes.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    // Transactions
    BlocProvider(
      create: (context) => getIt<TransactionsCubit>(),
      child: const TransactionsScreen(), 
    ),
    
    // SendInquiry
    BlocProvider(
      create: (context) => getIt<InquiryCubit>(),
      child: const SendInquiryScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentIndex == 0 ? "My Transactions" : "Support & Inquiry",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: 'Logout',
          )
        ],
      ),

      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              activeIcon: Icon(Icons.account_balance_wallet),
              label: 'Transactions',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.support_agent_outlined),
              activeIcon: Icon(Icons.support_agent),
              label: 'Inquiry',
            ),
          ],
        ),
      ),
    );
  }


  // logout method
  Future<void> _logout(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final token = await SharedPrefHelper.getSecuredString(SharedPrefKeys.userToken);
      
      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
      
      var dio = Dio();
      var response = await dio.get(
        '${ApiConstants.apiBaseUrl}${ApiConstants.logout}', 
        options: Options(headers: headers),
      );

      if (context.mounted) Navigator.pop(context);

      if (response.statusCode == 200) {
        await SharedPrefHelper.clearAllSecuredData();
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.loginScreen,
            (route) => false,
          );
        }
      } else {
        _showErrorSnackBar(context, "Logout failed: ${response.statusMessage}");
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        _showErrorSnackBar(context, "Error: $e");
      }
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }
}