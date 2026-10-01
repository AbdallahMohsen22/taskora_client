import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/error_helper.dart';
import 'package:taskora/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora/features/auth/verify_account/data/repositories/resend_otp_repository.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_state.dart';

class ResendOtpCubit extends Cubit<ResendOtpState> {
  ResendOtpCubit() : super(const ResendOtpState.initial());

  static ResendOtpCubit get(BuildContext context) =>
      BlocProvider.of<ResendOtpCubit>(context);

  final ResendOtpRepository _resendOtpRepository = di<ResendOtpRepository>();

  Future<void> resendOtp({
    required String identifier,
    String identifierType = 'phone',
  }) async {
    emit(const ResendOtpState.loading());

    try {
      final requestModel = ResendOtpRequestModel(
        identifier: identifier,
        identifierType: identifierType,
      );

      final resendOtpResponse = await _resendOtpRepository.resendOtp(
        requestModel,
      );

      if (resendOtpResponse.success) {
        emit(ResendOtpState.success(message: resendOtpResponse.message));
      } else {
        emit(ResendOtpState.error(message: resendOtpResponse.message));
      }
    } on DioException catch (e) {
      final errorMessage = ErrorHelper.extractErrorMessage(e);
      emit(ResendOtpState.error(message: errorMessage));
    } catch (e) {
      emit(ResendOtpState.error(message: e.toString()));
    }
  }
}
