import 'package:taskora/features/booking/data/models/get_branches_response_model.dart';

abstract class BranchesState {
  const BranchesState();
}

class BranchesInitial extends BranchesState {
  const BranchesInitial();
}

class BranchesLoading extends BranchesState {
  const BranchesLoading();
}

class BranchesLoaded extends BranchesState {
  final List<BranchData> branches;
  final int? selectedBranchId;

  const BranchesLoaded({
    required this.branches,
    this.selectedBranchId,
  });

  BranchesLoaded copyWith({
    List<BranchData>? branches,
    int? selectedBranchId,
  }) {
    return BranchesLoaded(
      branches: branches ?? this.branches,
      selectedBranchId: selectedBranchId ?? this.selectedBranchId,
    );
  }
}

class BranchesError extends BranchesState {
  final String message;
  const BranchesError(this.message);
}
