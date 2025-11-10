part of 'about_cubit.dart';

abstract class AboutState {}

class AboutInitial extends AboutState {}

class AboutLoading extends AboutState {}

class AboutLoaded extends AboutState {

  AboutLoaded(this.aboutData);
  final AboutEntity aboutData;
}

class AboutError extends AboutState {

  AboutError(this.message);
  final String message;
}
