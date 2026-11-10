import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_state.dart';

class AdvertisementsCubit extends Cubit<AdvertisementsState> {
  AdvertisementsCubit() : super(const AdvertisementsState.initial());

  static AdvertisementsCubit get(BuildContext context) =>
      BlocProvider.of<AdvertisementsCubit>(context);

  final AdvertisementsRepository _advertisementsRepository =
      di<AdvertisementsRepository>();

  // ── Pagination state ─────────────────────────────────────────────────────
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isFetching = false;
  List<Advertisement> _allAds = [];

  // Filter state – stored so loadMore can reuse the same filters
  int? _minPrice;
  int? _maxPrice;
  int? _categoryId;

  bool get hasMore => _hasMore;

  // ── Public API ────────────────────────────────────────────────────────────

  /// Initial / refresh load. Resets pagination and applies new filters.
  Future<void> loadAdvertisements({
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
    _allAds = [];
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    _categoryId = categoryId;

    if (showLoading) emit(const AdvertisementsState.loading());
    await _fetch();
  }

  /// Load the next page (called by scroll listener).
  Future<void> loadMore() async {
    if (_isFetching || !_hasMore) return;

    // Show bottom spinner while keeping current list visible
    state.maybeWhen(
      success: (advertisementsData, _) {
        emit(AdvertisementsState.success(
          advertisementsData: advertisementsData,
          isLoadingMore: true,
        ));
      },
      orElse: () {},
    );

    await _fetch();
  }

  void refreshAdvertisements() => loadAdvertisements(
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        categoryId: _categoryId,
      );

  // ── Private helpers ───────────────────────────────────────────────────────

  Future<void> _fetch() async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      final response = await _advertisementsRepository.getAllAdvertisements(
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        categoryId: _categoryId,
        page: _currentPage,
      );

      if ((response.success ?? false) && response.data != null) {
        final pageData = response.data!;

        if (pageData.data != null && pageData.data!.isNotEmpty) {
          _allAds.addAll(pageData.data!);

          final lastPage = pageData.lastPage ?? 1;
          _hasMore = _currentPage < lastPage;
          _currentPage++;

          // Build a merged AdvertisementData with ALL accumulated ads
          final merged = AdvertisementData(
            currentPage: pageData.currentPage,
            data: List.unmodifiable(_allAds),
            firstPageUrl: pageData.firstPageUrl,
            from: pageData.from,
            lastPage: pageData.lastPage,
            lastPageUrl: pageData.lastPageUrl,
            links: pageData.links,
            nextPageUrl: pageData.nextPageUrl,
            path: pageData.path,
            perPage: pageData.perPage,
            prevPageUrl: pageData.prevPageUrl,
            to: pageData.to,
            total: pageData.total,
          );

          emit(AdvertisementsState.success(advertisementsData: merged));
          logI(
            'Loaded page ${_currentPage - 1}: ${pageData.data!.length} ads '
            '(total: ${_allAds.length}, hasMore: $_hasMore)',
          );
        } else {
          // Empty page
          if (_allAds.isEmpty) {
            emit(const AdvertisementsState.empty());
          } else {
            // Already have items – just mark no more pages
            _hasMore = false;
            state.maybeWhen(
              success: (advertisementsData, _) {
                emit(AdvertisementsState.success(
                  advertisementsData: advertisementsData,
                ));
              },
              orElse: () {},
            );
          }
          logW('No (more) advertisements found on page $_currentPage');
        }
      } else {
        emit(AdvertisementsState.error(
          message: response.message ?? 'Failed to load advertisements',
        ));
        logE('Failed to load advertisements: ${response.message}');
      }
    } catch (e, stackTrace) {
      emit(AdvertisementsState.error(message: e.toString()));
      logE('Error loading advertisements: $e');
      logE('Stacktrace: $stackTrace');
    } finally {
      _isFetching = false;
    }
  }
}
