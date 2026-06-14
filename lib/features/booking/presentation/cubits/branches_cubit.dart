import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_state.dart';
import 'package:taskora/features/main/orders/data/repositories/orders_repository.dart';

class BranchesCubit extends Cubit<BranchesState> {
  BranchesCubit() : super(const BranchesInitial());

  static BranchesCubit get(BuildContext context) =>
      BlocProvider.of<BranchesCubit>(context);

  final OrdersRepository _ordersRepository = di<OrdersRepository>();

  Future<void> getBranches() async {
    emit(const BranchesLoading());

    try {
      final response = await _ordersRepository.getBranches();

      if (response.success ?? false) {
        emit(BranchesLoaded(
          branches: response.data ?? [],
          selectedBranchId: null, // Initially none selected
        ));
      } else {
        emit(BranchesError(response.message ?? 'Failed to retrieve branches'));
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(BranchesError(errorMessage));
    } catch (e) {
      emit(BranchesError(e.toString()));
    }
  }

  void selectBranch(int branchId) {
    if (state is BranchesLoaded) {
      final currentState = state as BranchesLoaded;
      emit(currentState.copyWith(selectedBranchId: branchId));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        return data['error'].toString();
      }
    }
    return 'An error occurred while fetching branches';
  }
}
