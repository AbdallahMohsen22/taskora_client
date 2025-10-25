import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_request_model.dart';
import 'package:taskora/features/gifts/domain/services/send_gift_service.dart';
import 'package:taskora/features/gifts/presentation/cubits/send_gift_state.dart';

@injectable
class SendGiftCubit extends Cubit<SendGiftState> {
  SendGiftCubit() : super(const SendGiftInitial());

  static SendGiftCubit get(BuildContext context) =>
      BlocProvider.of<SendGiftCubit>(context);

  final SendGiftService _sendGiftService = di<SendGiftService>();

  Future<void> sendGift(SendGiftsRequestModel request) async {
    emit(const SendGiftLoading());

    try {
      final response = await _sendGiftService.sendGift(request);

      if (response != null) {
        emit(SendGiftSuccess(response: response));
      } else {
        emit(const SendGiftError(message: 'Failed to send gift'));
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(SendGiftError(message: errorMessage));
    } catch (e) {
      emit(SendGiftError(message: e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      // Check for validation errors first
      if (data["errors"] is Map<String, dynamic>) {
        final errorsMap = data["errors"] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join("\n");
      }
      // Fallback to message field
      if (data["message"] != null) {
        return data["message"].toString();
      }
    }
    if (data is String) return data;
    return "An error occurred. Please try again.";
  }
}

