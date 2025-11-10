import 'package:taskora/features/sliders/data/models/sliders_response_model.dart';

sealed class SlidersState {
  const SlidersState();
}

class SlidersInitial extends SlidersState {
  const SlidersInitial();
}

class SlidersLoading extends SlidersState {
  const SlidersLoading();
}

class SlidersSuccess extends SlidersState {

  const SlidersSuccess({required this.sliders});
  final List<SliderData> sliders;
}

class SlidersError extends SlidersState {

  const SlidersError({required this.message});
  final String message;
}
