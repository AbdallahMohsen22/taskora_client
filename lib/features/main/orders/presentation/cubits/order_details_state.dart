part of 'order_details_cubit.dart';

class OrderDetailsState {
  final String status;
  final String? message;
  final OrderDetailsData? orderDetails;

  const OrderDetailsState({
    required this.status,
    this.message,
    this.orderDetails,
  });

  const OrderDetailsState.initial()
      : status = 'initial',
        message = null,
        orderDetails = null;

  const OrderDetailsState.loading()
      : status = 'loading',
        message = null,
        orderDetails = null;

  const OrderDetailsState.success({required OrderDetailsData orderDetails})
      : status = 'success',
        message = null,
        orderDetails = orderDetails;

  const OrderDetailsState.error({required String message})
      : status = 'error',
        message = message,
        orderDetails = null;

  bool get isLoading => status == 'loading';
  bool get isSuccess => status == 'success';
  bool get isError => status == 'error';
  bool get isInitial => status == 'initial';
}

