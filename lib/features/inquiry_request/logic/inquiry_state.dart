abstract class InquiryState {}

class InquiryInitial extends InquiryState {}

class InquiryLoading extends InquiryState {}

class InquirySuccess extends InquiryState {
  final String message;
  InquirySuccess(this.message);
}

class InquiryError extends InquiryState {
  final String error;
  InquiryError(this.error);
}