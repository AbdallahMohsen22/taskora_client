import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/data/models/booking_data.dart';
import 'package:taskora/features/main/orders/data/models/create_order_request_model.dart';
import 'package:taskora/features/main/orders/data/repositories/orders_repository.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_state.dart';

class CreateOrderCubit extends Cubit<CreateOrderState> {
  CreateOrderCubit() : super(const CreateOrderState.initial());

  static CreateOrderCubit get(BuildContext context) =>
      BlocProvider.of<CreateOrderCubit>(context);

  final OrdersRepository _ordersRepository = di<OrdersRepository>();

  // Form data
  String? _itemNumber;
  int? _serviceId;
  String? _paymentMethod;
  int? _isScheduled;
  String? _startDate;
  String? _startTime;
  Map<String, String>? _orderDetails;
  Map<String, int>? _quantity;
  double? _discountValue;
  String? _type;
  int? _nearestBranchId;
  List<BookingItem>? _items;

  // Setters for form data
  void setItemNumber(String value) => _itemNumber = value;
  void setServiceId(int value) => _serviceId = value;
  void setPaymentMethod(String value) => _paymentMethod = value;
  void setIsScheduled(int value) => _isScheduled = value;
  void setStartDate(String? value) => _startDate = value;
  void setStartTime(String? value) => _startTime = value;
  void setOrderDetails(Map<String, String>? value) => _orderDetails = value;
  void setQuantity(Map<String, int>? value) => _quantity = value;
  void setDiscountValue(double? value) => _discountValue = value;
  void setType(String value) => _type = value;
  void setNearestBranchId(int value) => _nearestBranchId = value;
  void setItems(List<BookingItem>? value) => _items = value;

  // Getters for form data
  String? get itemNumber => _itemNumber; // This represents the quantity
  int? get serviceId => _serviceId;
  String? get paymentMethod => _paymentMethod;
  int? get isScheduled => _isScheduled;
  String? get startDate => _startDate;
  String? get startTime => _startTime;
  Map<String, String>? get orderDetails => _orderDetails;
  Map<String, int>? get quantity => _quantity;
  double? get discountValue => _discountValue;
  String? get type => _type;
  int? get nearestBranchId => _nearestBranchId;

  bool get isFormValid => _validateForm();

  bool _validateForm() {
    // Required fields
    if (_itemNumber == null || _itemNumber!.isEmpty) {
      return false;
    }

    if (_serviceId == null) {
      return false;
    }

    if (_paymentMethod == null || _paymentMethod!.isEmpty) {
      return false;
    }

    if (_isScheduled == null) {
      return false;
    }

    if (_type == null || _type!.isEmpty) {
      return false;
    }

    if (_nearestBranchId == null) {
      return false;
    }

    // If scheduled, date and time are required
    if (_isScheduled == 1) {
      if (_startDate == null || _startDate!.isEmpty) {
        return false;
      }
      if (_startTime == null || _startTime!.isEmpty) {
        return false;
      }
    }

    return true;
  }

  Future<void> createOrder() async {
    // Validate all required fields
    if (!_validateForm()) {
      final missingFields = <String>[];

      if (_itemNumber == null || _itemNumber!.isEmpty) {
        missingFields.add('Item Number (quantity)');
      }
      if (_serviceId == null) {
        missingFields.add('Service ID');
      }
      if (_paymentMethod == null || _paymentMethod!.isEmpty) {
        missingFields.add('Payment Method');
      }
      if (_type == null || _type!.isEmpty) {
        missingFields.add('Type');
      }
      if (_nearestBranchId == null) {
        missingFields.add('Branch ID');
      }
      if (_isScheduled == 1) {
        if (_startDate == null || _startDate!.isEmpty) {
          missingFields.add('Start Date');
        }
        if (_startTime == null || _startTime!.isEmpty) {
          missingFields.add('Start Time');
        }
      }

      emit(
        CreateOrderState.error(
          message:
              'Please fill all required fields: ${missingFields.join(', ')}',
        ),
      );
      return;
    }

    emit(const CreateOrderState.loading());

    try {
      if (_items != null && _items!.isNotEmpty) {
        logI('Creating multiple orders for ${_items!.length} items');
        String? lastMessage;
        String? lastPaymentUrl;
        int? lastOrderId;

        for (final item in _items!) {
          final requestModel = CreateOrderRequestModel(
            itemNumber: item.itemNumber,
            serviceId: item.serviceId,
            paymentMethod: _paymentMethod!,
            isScheduled: _isScheduled!,
            startDate: _isScheduled == 1 ? _startDate : null,
            startTime: _isScheduled == 1 ? _startTime : null,
            orderDetails: _orderDetails,
            quantity: item.quantity,
            discountValue: _discountValue,
            type: item.type,
            nearestBranchId: _nearestBranchId!,
          );

          final response = await _ordersRepository.createOrder(requestModel);
          if (response.success ?? false) {
            lastMessage = response.message;
            lastPaymentUrl = response.data?.paymentUrl;
            lastOrderId = response.data?.orderId;
            logI(
              'Order created for service ${item.serviceId}, ID: $lastOrderId',
            );
          } else {
            emit(
              CreateOrderState.error(
                message:
                    response.message ?? 'Failed to create one of the orders',
              ),
            );
            return;
          }
        }

        emit(
          CreateOrderState.success(
            paymentUrl: lastPaymentUrl,
            orderId: lastOrderId,
            message: lastMessage ?? 'All orders created successfully',
          ),
        );
      } else {
        final requestModel = CreateOrderRequestModel(
          itemNumber: _itemNumber!,
          serviceId: _serviceId!,
          paymentMethod: _paymentMethod!,
          isScheduled: _isScheduled!,
          startDate: _isScheduled == 1 ? _startDate : null,
          startTime: _isScheduled == 1 ? _startTime : null,
          orderDetails: _orderDetails,
          quantity: _quantity?.isNotEmpty ?? false ? _quantity : null,
          discountValue: _discountValue,
          type: _type!,
          nearestBranchId: _nearestBranchId!,
        );

        final response = await _ordersRepository.createOrder(requestModel);

        if (response.success ?? false) {
          emit(
            CreateOrderState.success(
              paymentUrl: response.data?.paymentUrl,
              orderId: response.data?.orderId,
              message: response.message ?? 'Order created successfully',
            ),
          );
          logI('Order created successfully');
        } else {
          emit(
            CreateOrderState.error(
              message: response.message ?? 'Failed to create order',
            ),
          );
          logE('Failed to create order: ${response.message}');
        }
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CreateOrderState.error(message: errorMessage));
      logE('Dio error creating order: $errorMessage');
    } catch (e) {
      emit(CreateOrderState.error(message: e.toString()));
      logE('Error creating order: $e');
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) {
      return 'Network error occurred';
    }

    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message != null && message is String) {
        return message;
      }
    }

    return 'An error occurred while creating the order';
  }

  void reset() {
    _itemNumber = null;
    _serviceId = null;
    _paymentMethod = null;
    _isScheduled = null;
    _startDate = null;
    _startTime = null;
    _orderDetails = null;
    _quantity = null;
    _discountValue = null;
    _type = null;
    _nearestBranchId = null;
    _items = null;
    emit(const CreateOrderState.initial());
  }
}
