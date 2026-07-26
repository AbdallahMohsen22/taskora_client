import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';

part 'search_state.freezed.dart';

@freezed
sealed class SearchState with _$SearchState {
  const factory SearchState.initial() = _Initial;
  const factory SearchState.loading() = _Loading;
  const factory SearchState.success({
    required List<ServiceItem> services,
  }) = _Success;
  const factory SearchState.searchResults({
    required List<ServiceItem> filteredServices,
  }) = _SearchResults;
  const factory SearchState.empty() = _Empty;
  const factory SearchState.error({
    required String message,
  }) = _Error;
}
