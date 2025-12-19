// import 'package:banking_app/core/networking/api_result.dart';
// import 'package:banking_app/features/home_screen/logic/home_screen_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../data/repo/home_repo.dart';


// class HomeCubit extends Cubit<HomeState> {
//   final HomeRepo _homeRepo;

//   HomeCubit(this._homeRepo) : super(const HomeState.initial());

//   void getTransactions() async {
//     emit(const HomeState.loading());
//     final response = await _homeRepo.getTransactions();
//     response.when(
//       success: (transactions) {
//         emit(HomeState.success(transactions));
//       },
//       failure: (error) {
//         emit(HomeState.error(error));
//       },
//     );
//   }
// }