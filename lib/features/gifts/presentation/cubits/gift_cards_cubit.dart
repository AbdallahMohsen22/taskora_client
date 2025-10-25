import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/gifts/domain/services/gift_cards_service.dart';
import 'package:taskora/features/gifts/presentation/cubits/gift_cards_state.dart';

@injectable
class GiftCardsCubit extends Cubit<GiftCardsState> {
  GiftCardsCubit() : super(const GiftCardsInitial());

  static GiftCardsCubit get(BuildContext context) =>
      BlocProvider.of<GiftCardsCubit>(context);

  final GiftCardsService _giftCardsService = di<GiftCardsService>();

  Future<void> getGiftCards() async {
    emit(const GiftCardsLoading());

    try {
      final giftCards = await _giftCardsService.getGiftCardsList();

      if (giftCards.isNotEmpty) {
        emit(GiftCardsSuccess(giftCards: giftCards));
      } else {
        emit(const GiftCardsEmpty());
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(GiftCardsError(message: errorMessage));
    } catch (e) {
      emit(GiftCardsError(message: e.toString()));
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

  void refreshGiftCards() {
    getGiftCards();
  }
}
