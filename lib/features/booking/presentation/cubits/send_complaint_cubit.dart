import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/presentation/cubits/send_complaint_state.dart';

class SendComplaintCubit extends Cubit<SendComplaintState> {
  SendComplaintCubit() : super(const SendComplaintInitial());

  final ApiClient _apiClient = di<ApiClient>();

  Future<void> sendComplaint({
    required int orderId,
    required String type,
    required String complaintDescription,
    List<File>? images,
  }) async {
    try {
      emit(const SendComplaintLoading());

      final response = await _apiClient.sendOrderComplaint(
        orderId,
        type,
        complaintDescription,
        images ?? const [],
      );

      logI('SendComplaintCubit: Complaint submitted for order $orderId');
      emit(SendComplaintSuccess(response));
    } catch (e) {
      logE('SendComplaintCubit: Error submitting complaint - $e');
      emit(SendComplaintError(e.toString()));
    }
  }
}
