import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/sliders/data/models/sliders_response_model.dart' as model;
import 'package:taskora/features/sliders/data/repositories/sliders_repository.dart';
import 'package:taskora/features/sliders/presentation/cubits/sliders_state.dart';

class SlidersCubit extends Cubit<SlidersState> {
  SlidersCubit() : super(const SlidersInitial());

  static SlidersCubit get(BuildContext context) =>
      BlocProvider.of<SlidersCubit>(context);

  final SlidersRepository _slidersRepository = di<SlidersRepository>();

  Future<void> getSliders() async {
    emit(const SlidersLoading());

    try {
      final slidersResponse = await _slidersRepository.getSliders();

      if (slidersResponse.success ?? false && slidersResponse.data != null) {
        emit(SlidersSuccess(sliders: slidersResponse.data!));
      } else {
        _emitDummySliders();
        debugPrint('Failed to load sliders: ${slidersResponse.message}, showing dummy data');
      }
    } on DioException catch (e) {
      _emitDummySliders();
      debugPrint('DioError loading sliders: $e, showing dummy data');
    } catch (e) {
      _emitDummySliders();
      debugPrint('Error loading sliders: $e, showing dummy data');
    }
  }

  void _emitDummySliders() {
    final List<model.SliderData> dummySliders = [
      model.SliderData(
        id: 1,
        titleAr: "خدمات الصيانة المنزلية",
        titleEn: "Home Maintenance Services",
        sliderImage: "https://images.unsplash.com/photo-1581578731548-cff4694f587d?q=80&w=800",
      ),
      model.SliderData(
        id: 2,
        titleAr: "أفضل الفنيين بانتظارك",
        titleEn: "Best Technicians Await You",
        sliderImage: "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=800",
      ),
    ];
    emit(SlidersSuccess(sliders: dummySliders));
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
