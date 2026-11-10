import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_state.dart';

class AuctionsCubit extends Cubit<AuctionsState> {
  AuctionsCubit() : super(const AuctionsState.initial());

  static AuctionsCubit get(BuildContext context) =>
      BlocProvider.of<AuctionsCubit>(context);

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  // ── Pagination state ─────────────────────────────────────────────────────
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isFetching = false;
  List<Product> _allProducts = [];

  // Filter state – stored so loadMore can reuse the same filters
  int? _minPrice;
  int? _maxPrice;
  int? _categoryId;

  bool get hasMore => _hasMore;

  // ── Public API ────────────────────────────────────────────────────────────

  /// Initial / refresh load. Resets pagination and applies new filters.
  Future<void> loadAuctions({
    int? minPrice,
    int? maxPrice,
    int? categoryId,

    /// Pull-to-refresh passes false so the current list stays visible
    /// (with the refresh spinner) until the new data arrives.
    bool showLoading = true,
  }) async {
    if (_isFetching) return;

    // Reset pagination
    _currentPage = 1;
    _hasMore = true;
    _allProducts = [];
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    _categoryId = categoryId;

    if (showLoading) emit(const AuctionsState.loading());
    await _fetch();
  }

  /// Load the next page (called by scroll listener).
  Future<void> loadMore() async {
    if (_isFetching || !_hasMore) return;

    // Show bottom spinner while keeping current list visible
    state.maybeWhen(
      success: (auctionsData, _) {
        emit(AuctionsState.success(
          auctionsData: auctionsData,
          isLoadingMore: true,
        ));
      },
      orElse: () {},
    );

    await _fetch();
  }

  void refreshAuctions() => loadAuctions(
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        categoryId: _categoryId,
      );

  // ── Private helpers ───────────────────────────────────────────────────────

  Future<void> _fetch() async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      final response = await _auctionsRepository.getAllAuctions(
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        categoryId: _categoryId,
        page: _currentPage,
      );

      if (response.success ?? false) {
        final pageData = response.data;

        if (pageData?.data != null && pageData!.data!.isNotEmpty) {
          _allProducts.addAll(pageData.data!);

          final lastPage = pageData.last_page ?? 1;
          _hasMore = _currentPage < lastPage;
          _currentPage++;

          // Build a merged AuctionData that contains ALL accumulated products
          final merged = AuctionData(
            current_page: pageData.current_page,
            data: List.unmodifiable(_allProducts),
            first_page_url: pageData.first_page_url,
            from: pageData.from,
            last_page: pageData.last_page,
            last_page_url: pageData.last_page_url,
            links: pageData.links,
            next_page_url: pageData.next_page_url,
            path: pageData.path,
            per_page: pageData.per_page,
            prev_page_url: pageData.prev_page_url,
            to: pageData.to,
            total: pageData.total,
          );

          emit(AuctionsState.success(auctionsData: merged));
          logI(
            'Loaded page $_currentPage-1: ${pageData.data!.length} auctions '
            '(total: ${_allProducts.length}, hasMore: $_hasMore)',
          );
        } else {
          // Empty page
          if (_allProducts.isEmpty) {
            emit(const AuctionsState.empty());
          } else {
            // Already have items, just mark no more pages
            _hasMore = false;
            state.maybeWhen(
              success: (auctionsData, _) {
                emit(AuctionsState.success(auctionsData: auctionsData));
              },
              orElse: () {},
            );
          }
          logW('No (more) auctions found on page $_currentPage');
        }
      } else {
        emit(AuctionsState.error(
          message: response.message ?? 'Failed to load auctions',
        ));
        logE('Failed to load auctions: ${response.message}');
      }
    } catch (e, stackTrace) {
      emit(AuctionsState.error(message: e.toString()));
      logE('Error loading auctions: $e');
      logE('Stacktrace: $stackTrace');
    } finally {
      _isFetching = false;
    }
  }
}
