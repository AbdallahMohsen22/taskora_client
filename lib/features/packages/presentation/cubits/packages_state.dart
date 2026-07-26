import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';

part 'packages_state.freezed.dart';

@freezed
sealed class PackagesState with _$PackagesState {
  const factory PackagesState.initial() = _Initial;
  const factory PackagesState.loading() = _Loading;
  const factory PackagesState.success({
    required List<PackageItem> packages,
  }) = _Success;
  const factory PackagesState.empty() = _Empty;
  const factory PackagesState.error({
    required String message,
  }) = _Error;
}
