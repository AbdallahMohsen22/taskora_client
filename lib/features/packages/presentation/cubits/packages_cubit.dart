import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/packages/domain/services/packages_service.dart';
import 'package:taskora/features/packages/presentation/cubits/packages_state.dart';

class PackagesCubit extends Cubit<PackagesState> {
  PackagesCubit() : super(const PackagesState.initial());

  static PackagesCubit get(BuildContext context) =>
      BlocProvider.of<PackagesCubit>(context);

  final PackagesService _packagesService = di<PackagesService>();

  Future<void> loadPackages() async {
    emit(const PackagesState.loading());

    try {
      final packages = await _packagesService.getPackagesList();

      if (packages.isNotEmpty) {
        emit(PackagesState.success(packages: packages));
        logI('Loaded ${packages.length} packages successfully');
      } else {
        emit(const PackagesState.empty());
        logW('No packages found');
      }
    } catch (e) {
      emit(PackagesState.error(message: e.toString()));
      logE('Error loading packages: $e');
    }
  }

  void refreshPackages() {
    loadPackages();
  }
}
