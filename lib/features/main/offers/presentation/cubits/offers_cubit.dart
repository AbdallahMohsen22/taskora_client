import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/main/offers/data/models/get_all_offers_response_model.dart';
import 'package:taskora/features/main/offers/domain/services/offers_service.dart';

part 'offers_state.dart';
part 'offers_cubit.freezed.dart';

class OffersCubit extends Cubit<OffersState> {
  OffersCubit() : super(const OffersState.initial());

  static OffersCubit get(BuildContext context) =>
      BlocProvider.of<OffersCubit>(context);

  final OffersService _packagesService = di<OffersService>();

  Future<void> loadOffers() async {
    emit(const OffersState.loading());

    try {
      final offers = await _packagesService.getAllOffers();

      if (offers != null && offers.data != null && offers.data!.isNotEmpty) {
        emit(OffersState.success(offers: offers.data!));
      } else {
        emit(const OffersState.empty());
      }
    } catch (e) {
      emit(OffersState.error(message: e.toString()));
    }
  }
}
