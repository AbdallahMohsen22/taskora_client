import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/booking/data/models/review_order_request_model.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/presentation/cubits/review_order_state.dart';

class ReviewOrderCubit extends Cubit<ReviewOrderState> {
  ReviewOrderCubit() : super(const ReviewOrderInitial());

  final ApiClient _apiClient = di<ApiClient>();

  Future<void> reviewOrder({
    required int orderId,
    required int serviceQualityRating,
    required int punctualityRating,
    required int easyOfDealingRating,
    required int priceVsQualityRating,
    required int generalRating,
    required String review,
  }) async {
    try {
      emit(const ReviewOrderLoading());

      final requestModel = ReviewOrderRequestModel(
        orderId: orderId,
        serviceQualityRating: serviceQualityRating,
        punctualityRating: punctualityRating,
        easyOfDealingRating: easyOfDealingRating,
        priceVsQualityRating: priceVsQualityRating,
        generalRating: generalRating,
        review: review,
      );

      logI('ReviewOrderCubit: Submitting review for order ID: $orderId');
      final response = await _apiClient.reviewOrder(requestModel);

      logI(
        'ReviewOrderCubit: Review submitted successfully - ${response.message}',
      );
      emit(ReviewOrderSuccess(response.message));
    } catch (e) {
      logE('ReviewOrderCubit: Error submitting review - $e');
      emit(ReviewOrderError(e.toString()));
    }
  }
}
