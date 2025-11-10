import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/create_advertisement_request_model.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_state.dart';

class CreateAdvertisementCubit extends Cubit<CreateAdvertisementState> {
  CreateAdvertisementCubit() : super(const CreateAdvertisementState.initial());

  static CreateAdvertisementCubit get(BuildContext context) =>
      BlocProvider.of<CreateAdvertisementCubit>(context);

  final AdvertisementsRepository _advertisementsRepository =
      di<AdvertisementsRepository>();

  Future<void> createAdvertisement(
    CreateAdvertisementRequestModel request,
  ) async {
    emit(const CreateAdvertisementState.loading());

    try {
      final response = await _advertisementsRepository.createAdvertisement(
        request,
      );

      if (response.success ?? false) {
        emit(
          CreateAdvertisementState.success(
            message: response.message ?? 'Advertisement created successfully',
          ),
        );
        logI('Advertisement created successfully');
      } else {
        emit(
          CreateAdvertisementState.error(
            message: response.message ?? 'Failed to create advertisement',
          ),
        );
        logE('Failed to create advertisement: ${response.message}');
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CreateAdvertisementState.error(message: errorMessage));
      logE('Dio error creating advertisement: $errorMessage');
    } catch (e) {
      emit(CreateAdvertisementState.error(message: e.toString()));
      logE('Error creating advertisement: $e');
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

    return 'An error occurred while creating the advertisement';
  }

  void reset() {
    emit(const CreateAdvertisementState.initial());
  }
}
