part of 'faq_cubit.dart';

abstract class FaqState {}

class FaqInitial extends FaqState {}

class FaqLoading extends FaqState {}

class FaqLoaded extends FaqState {

  FaqLoaded(this.faqs);
  final List<FaqEntity> faqs;
}

class FaqError extends FaqState {

  FaqError(this.message);
  final String message;
}
