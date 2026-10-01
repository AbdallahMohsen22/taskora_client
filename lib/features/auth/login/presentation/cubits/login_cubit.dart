import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/error_helper.dart';
import 'package:taskora/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora/features/auth/login/data/repositories/login_repository.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState.initial());

  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  final LoginRepository _loginRepository = di<LoginRepository>();

  Future<void> login({
    String? email,
    String? phoneNumber,
  }) async {
    emit(const LoginState.loading());

    try {
      final requestModel = LoginRequestModel(
        email: email,
        phoneNumber: phoneNumber,
      );

      final loginResponse = await _loginRepository.login(requestModel);

      if (loginResponse.success) {
        emit(LoginState.success(message: loginResponse.message));
      } else {
        emit(LoginState.error(message: loginResponse.message));
      }
    } on DioException catch (e) {
      final errorMessage = ErrorHelper.extractErrorMessage(e);
      emit(LoginState.error(message: errorMessage));
    } catch (e) {
      emit(LoginState.error(message: e.toString()));
    }
  }
}
