
import 'package:banking_app/core/notifications/FcmService.dart';
import 'package:banking_app/core/notifications/notification_service.dart';
import 'package:banking_app/features/get_transactions.dart/data/repo/get_transactions_repo.dart';
import 'package:banking_app/features/get_transactions.dart/logic/transactions_cubit.dart';
import 'package:banking_app/features/home_screen/data/repo/home_repo.dart';
import 'package:banking_app/features/home_screen/logic/home_screen_cubit.dart';
import 'package:banking_app/features/inquiry_request/data/repo/inquiry_repo.dart';
import 'package:banking_app/features/inquiry_request/logic/inquiry_cubit.dart';
import 'package:get_it/get_it.dart';

import '../../features/login/data/repo/login_repo.dart';
import '../../features/login/logic/login_cubit.dart';
import '../networking/api_service.dart';
import '../networking/dio_factory.dart';


final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Dio & ApiService
  final dio = await DioFactory.getDio();

  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  // login
  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));

// Transactions
  getIt.registerLazySingleton<TransactionsRepo>(() => TransactionsRepo(getIt()));
getIt.registerFactory<TransactionsCubit>(() => TransactionsCubit(getIt()));

// Send Inquiry
  getIt.registerLazySingleton<InquiryRepo>(() => InquiryRepo(getIt()));
  getIt.registerFactory<InquiryCubit>(() => InquiryCubit(getIt()));







// Notification Service
getIt.registerLazySingleton<NotificationService>(
  () => NotificationService(),
);

// FCM Service يربط مع NotificationService مباشرة
getIt.registerLazySingleton<FcmService>(
  () => FcmService(getIt<NotificationService>()),
);


  // ربط Observer مع Subject
  final notificationService = getIt<NotificationService>();
  final fcmService = getIt<FcmService>();

  notificationService.attach(fcmService);

}