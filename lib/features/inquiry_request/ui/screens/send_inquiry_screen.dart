import 'package:banking_app/core/shared_widgets/app_text_button.dart';
import 'package:banking_app/core/shared_widgets/app_text_formField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/inquiry_cubit.dart';
import '../../logic/inquiry_state.dart';

class SendInquiryScreen extends StatelessWidget {
  const SendInquiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   // title: const Text("Send Inquiry"),
      // ),
      body: BlocConsumer<InquiryCubit, InquiryState>(
        listener: (context, state) {
          if (state is InquirySuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            // Navigator.pop(context); 
          } else if (state is InquiryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<InquiryCubit>();
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Have a question?",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  
                  // Title Field
                  AppTextFormField(
                    controller: cubit.titleController,
                    hintText: "Subject / Title",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a title";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Description Field
                  AppTextFormField(
                    controller: cubit.descriptionController,
                    hintText: "Describe your issue...",
                    // ملاحظة: إذا قمت بتحديث AppTextFormField ليقبل maxLines مرره هنا
                    // maxLines: 5, 
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a description";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  // Submit Button
                  state is InquiryLoading
                      ? const Center(child: CircularProgressIndicator())
                      : AppTextButton(
                          buttonText: "Submit Inquiry",
                          textStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                          onPressed: () {
                            cubit.emitSendInquiry();
                          },
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}