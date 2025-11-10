import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';
import 'package:taskora/features/main/orders/data/repositories/orders_repository.dart';

part 'order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit() : super(const OrderDetailsState.initial());

  static OrderDetailsCubit get(BuildContext context) =>
      BlocProvider.of<OrderDetailsCubit>(context);

  final OrdersRepository _ordersRepository = di<OrdersRepository>();

  Future<void> getOrderDetails(int orderId) async {
    emit(const OrderDetailsState.loading());

    try {
      final response = await _ordersRepository.getOrderDetails(orderId);

      if (response.success ?? false && response.data != null) {
        logI('Order details loaded successfully for orderId: $orderId');
        emit(OrderDetailsState.success(orderDetails: response.data!));
      } else {
        emit(
          OrderDetailsState.error(
            message: response.message ?? 'Failed to load order details',
          ),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      logE('Error loading order details: $errorMessage');
      emit(OrderDetailsState.error(message: errorMessage));
    } catch (e) {
      logE('Unexpected error loading order details: $e');
      emit(OrderDetailsState.error(message: e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        return data['error'].toString();
      }
    }
    return 'An error occurred. Please try again.';
  }
}
