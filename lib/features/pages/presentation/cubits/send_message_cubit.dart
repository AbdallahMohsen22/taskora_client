import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/pages/data/models/send_message_request_body.dart';
import 'package:taskora/features/pages/domain/repositories/pages_repository.dart';
import 'package:taskora/features/pages/presentation/cubits/send_message_state.dart';

class SendMessageCubit extends Cubit<SendMessageState> {
  SendMessageCubit() : super(const SendMessageInitial());

  static SendMessageCubit get(BuildContext context) =>
      BlocProvider.of<SendMessageCubit>(context);

  final PagesRepository _pagesRepository = di<PagesRepository>();

  Future<void> sendMessage(SendMessageRequestBody request) async {
    emit(const SendMessageLoading());

    try {
      final response = await _pagesRepository.sendMessage(request);

      if (response.success) {
        emit(SendMessageSuccess(response: response));
        logI('Message sent successfully: ${response.message}');
      } else {
        emit(SendMessageError(message: response.message));
        logE('Failed to send message: ${response.message}');
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(SendMessageError(message: errorMessage));
      logE('DioException sending message: $errorMessage');
    } catch (e) {
      emit(SendMessageError(message: e.toString()));
      logE('Error sending message: $e');
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) return 'An error occurred. Please try again.';

    if (data is Map<String, dynamic>) {
      // Try common error message fields
      if (data.containsKey('message')) {
        final message = data['message'];
        if (message is String) return message;
        if (message is List && message.isNotEmpty) {
          return message.first.toString();
        }
      }
      if (data.containsKey('error')) {
        final error = data['error'];
        if (error is String) return error;
        if (error is Map && error.containsKey('message')) {
          return error['message'].toString();
        }
      }
      // Check for validation errors
      if (data.containsKey('errors')) {
        final errors = data['errors'];
        if (errors is Map) {
          final firstError = errors.values.first;
          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }
        }
      }
    }

    return 'An error occurred. Please try again.';
  }
}

