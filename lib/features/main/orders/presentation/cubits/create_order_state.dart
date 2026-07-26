import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_order_state.freezed.dart';

@freezed
sealed class CreateOrderState with _$CreateOrderState {
  const factory CreateOrderState.initial() = _Initial;
  const factory CreateOrderState.loading() = _Loading;
  const factory CreateOrderState.success({
    String? paymentUrl,
    int? orderId,
    @Default('Order created successfully') String message,
  }) = _Success;
  const factory CreateOrderState.error({
    required String message,
  }) = _Error;
}
