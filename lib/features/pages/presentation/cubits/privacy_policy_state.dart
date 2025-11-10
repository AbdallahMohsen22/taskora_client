part of 'privacy_policy_cubit.dart';

abstract class PrivacyPolicyState {}

class PrivacyPolicyInitial extends PrivacyPolicyState {}

class PrivacyPolicyLoading extends PrivacyPolicyState {}

class PrivacyPolicyLoaded extends PrivacyPolicyState {

  PrivacyPolicyLoaded(this.privacyPolicyData);
  final PrivacyPolicyEntity privacyPolicyData;
}

class PrivacyPolicyError extends PrivacyPolicyState {

  PrivacyPolicyError(this.message);
  final String message;
}
