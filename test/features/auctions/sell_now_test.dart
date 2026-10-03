import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_state.dart';

void main() {
  for (final success in [true, false]) {
    test('sell confirmation posts to the endpoint (success: $success)', () async {
      final requests = <RequestOptions>[];
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            requests.add(options);
            handler.resolve(
              Response<Map<String, dynamic>>(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'success': success,
                  'message': success ? 'Auction sold' : 'No bids available',
                },
              ),
            );
          },
        ),
      );
      di.registerSingleton<AuctionsRepository>(
        AuctionsRepository(ApiClient(dio)),
      );
      final cubit = AuctionDetailsCubit();
      addTearDown(() async {
        await cubit.close();
        await di.unregister<AuctionsRepository>();
        dio.close();
      });

      final response = await cubit.sellNow(52, refreshDetails: false);

      expect(response.success, success);
      expect(response.message, success ? 'Auction sold' : 'No bids available');
      expect(requests, hasLength(1));
      expect(requests.single.method, 'POST');
      expect(
        requests.single.path,
        ApiConstants.sellNowEndPoint.replaceAll('{auctionId}', '52'),
      );
      // The caller displays the result before starting the details refresh.
      expect(cubit.state, const AuctionDetailsState.initial());
    });
  }
}
