import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/my_auctions_state.dart';

class MyAuctionsCubit extends Cubit<MyAuctionsState> {
  MyAuctionsCubit() : super(const MyAuctionsState.initial());

  static MyAuctionsCubit get(BuildContext context) =>
      BlocProvider.of<MyAuctionsCubit>(context);

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  int _currentPage = 1;
  bool _hasMore = true;
  bool _isFetching = false;

  bool get hasMore => _hasMore;

  Future<void> loadMyAuctions({bool refresh = false}) async {
    if (_isFetching) return;
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
    }
    if (!_hasMore && !refresh) return;

    _isFetching = true;

    if (_currentPage == 1) {
      emit(const MyAuctionsState.loading());
    }

    try {
      final response = await _auctionsRepository.getMyAuctions(
        page: _currentPage,
      );

      if (response.success ?? false) {
        final auctionsData = response.data;

        if (auctionsData?.data != null && auctionsData!.data!.isNotEmpty) {
          // Check if there are more pages
          final lastPage = auctionsData.last_page ?? 1;
          _hasMore = _currentPage < lastPage;
          _currentPage++;

          emit(MyAuctionsState.success(auctionsData: auctionsData));
          logI('Loaded ${auctionsData.data?.length} my auctions successfully');
        } else {
          emit(const MyAuctionsState.empty());
          _hasMore = false;
          logW('No my auctions found');
        }
      } else {
        emit(
          MyAuctionsState.error(
            message: response.message ?? 'Failed to load my auctions',
          ),
        );
        logE('Failed to load my auctions: ${response.message}');
      }
    } catch (e, stackTrace) {
      emit(MyAuctionsState.error(message: e.toString()));
      logE('Error loading my auctions: $e');
      logE('Error loading my auctions: $stackTrace');
    } finally {
      _isFetching = false;
    }
  }
}
