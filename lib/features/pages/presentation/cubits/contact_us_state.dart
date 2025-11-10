part of 'contact_us_cubit.dart';

abstract class ContactUsState {}

class ContactUsInitial extends ContactUsState {}

class ContactUsLoading extends ContactUsState {}

class ContactUsLoaded extends ContactUsState {

  ContactUsLoaded(this.contactUsData);
  final ContactUsEntity contactUsData;
}

class ContactUsError extends ContactUsState {

  ContactUsError(this.message);
  final String message;
}
