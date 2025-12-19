import 'package:banking_app/core/routing/routes.dart';
import 'package:banking_app/features/get_transactions.dart/logic/transactions_cubit.dart';
import 'package:banking_app/features/get_transactions.dart/ui/screens/transactions_screen.dart';
import 'package:banking_app/features/inquiry_request/logic/inquiry_cubit.dart';
import 'package:banking_app/features/inquiry_request/ui/screens/send_inquiry_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/home_screen/ui/screens/home_screen.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/login/ui/screens/login_screen.dart';
import '../di/dependency_injection.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case Routes.signupScreen:
      // return MaterialPageRoute(builder: (_) => ());

      case Routes.homeScreen:
      return MaterialPageRoute(builder: (_) => HomeScreen());

      case Routes.getTransactions:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<TransactionsCubit>(),
            child: const TransactionsScreen(),
          ),
        );


      case Routes.sendInquiryScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<InquiryCubit>(),
            child: const SendInquiryScreen(),
          ),
        );

      default:
        return null;
    }
  }
}
