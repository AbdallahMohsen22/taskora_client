import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_response_model.dart';

part 'subscription_state.freezed.dart';

@freezed
sealed class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState.initial() = _Initial;
  const factory SubscriptionState.loading() = _Loading;
  const factory SubscriptionState.success({
    required SubscripePackagesResponseModel response,
  }) = _Success;
  const factory SubscriptionState.error({
    required String message,
  }) = _Error;
}
