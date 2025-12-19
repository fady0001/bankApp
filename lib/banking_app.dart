import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';

class BankingApp extends StatelessWidget {
  final AppRouter appRouter;
  final bool isUserLoggedIn;
  const BankingApp({super.key, required this.appRouter, required this.isUserLoggedIn});

  @override
  Widget build(BuildContext context) {
    return
     MaterialApp(
        title: 'Banking App',
        debugShowCheckedModeBanner: false,
        initialRoute: 
              // Routes.loginScreen,
              isUserLoggedIn ? Routes.homeScreen : Routes.loginScreen,

        onGenerateRoute: appRouter.generateRoute,
        
        theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF0D47A1), // لون بنكي مقترح
        colorScheme: ColorScheme.fromSwatch().copyWith(
        // colorScheme: ColorScheme.fromSeed(
          // seedColor: const Color(0xFF0D47A1), // لون بنكي أزرق داكن
          primary: const Color(0xFF0D47A1),
          surface: Colors.white,
          onPrimary: Colors.white,
          error: Colors.redAccent,
          secondary: const Color(0xFF42A5F5),
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Cairo',
      ),

      
      locale: const Locale('en'), 
      supportedLocales: const [Locale('en')],
      
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      );

  }
}
