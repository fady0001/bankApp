import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/inquiry_request.dart';
import '../data/repo/inquiry_repo.dart';
import 'inquiry_state.dart';

class InquiryCubit extends Cubit<InquiryState> {
  final InquiryRepo _inquiryRepo;
  
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  InquiryCubit(this._inquiryRepo) : super(InquiryInitial());

  Future<void> emitSendInquiry() async {
    if (!formKey.currentState!.validate()) return;

    emit(InquiryLoading());

    try {
      final request = InquiryRequest(
        title: titleController.text,
        description: descriptionController.text,
      );

      final response = await _inquiryRepo.sendInquiry(request);
      
      emit(InquirySuccess(response.message));
      
      titleController.clear();
      descriptionController.clear();
      
    } catch (error) {
      emit(InquiryError(error.toString()));
    }
  }
}