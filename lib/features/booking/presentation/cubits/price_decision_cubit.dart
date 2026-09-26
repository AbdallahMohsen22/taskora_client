import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/data/models/accept_price_request_model.dart';
import 'package:taskora/features/booking/data/models/reject_price_request_model.dart';
import 'package:taskora/features/booking/presentation/cubits/price_decision_state.dart';

class PriceDecisionCubit extends Cubit<PriceDecisionState> {
  PriceDecisionCubit() : super(const PriceDecisionInitial());

  final ApiClient _apiClient = di<ApiClient>();

  Future<void> acceptPrice({
    required int orderId,
    required String paymentMethod,
  }) async {
    try {
      emit(const PriceDecisionLoading());
      final response = await _apiClient.acceptPrice(
        orderId,
        AcceptPriceRequestModel(paymentMethod: paymentMethod),
      );
      logI('PriceDecisionCubit: Price accepted for order $orderId');
      emit(
        PriceAcceptedSuccess(
          response.message ?? '',
          response.data,
        ),
      );
    } catch (e) {
      logE('PriceDecisionCubit: Error accepting price - $e');
      emit(PriceDecisionError(e.toString()));
    }
  }

  Future<void> rejectPrice({
    required int orderId,
    required String reason,
  }) async {
    try {
      emit(const PriceDecisionLoading());
      final response = await _apiClient.rejectPrice(
        orderId,
        RejectPriceRequestModel(reason: reason),
      );
      logI('PriceDecisionCubit: Price rejected for order $orderId');
      emit(PriceRejectedSuccess(response.message ?? ''));
    } catch (e) {
      logE('PriceDecisionCubit: Error rejecting price - $e');
      emit(PriceDecisionError(e.toString()));
    }
  }
}
