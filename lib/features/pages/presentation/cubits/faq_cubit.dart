import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/pages/domain/entities/faq_entity.dart';
import 'package:taskora/features/pages/domain/repositories/pages_repository.dart';

part 'faq_state.dart';

class FaqCubit extends Cubit<FaqState> {

  FaqCubit(this._pagesRepository) : super(FaqInitial());
  final PagesRepository _pagesRepository;

  Future<void> getFaqs() async {
    emit(FaqLoading());
    try {
      final faqs = await _pagesRepository.getFaqs();
      emit(FaqLoaded(faqs));
    } catch (e) {
      emit(FaqError(e.toString()));
    }
  }
}
