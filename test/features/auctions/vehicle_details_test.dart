import 'package:flutter_test/flutter_test.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';

Map<String, dynamic> fixture() => {
  'id': 54,
  'status': 'under_revision',
  'category_id': 4,
  'auction': <String, dynamic>{
    'id': 34,
    'date': '2026-10-03',
    'start_time': '19:53:00',
    'end_time': '19:53:00',
  },
  'images': <dynamic>[],
  'auction_bids': <dynamic>[],
  'reviews': <dynamic>[],
  'comments': <dynamic>[],
  'user': {
    'id': 4,
    'first_name': 'Test',
    'last_name': 'Seller',
    'phone': '123',
  },
};

void main() {
  test('reads product vehicle values and accepts numeric mileage', () {
    final json = fixture()
      ..addAll({
        'mileage': 60000,
        'fuel_type': 'hybrid',
        'transmission': 'manual',
      });
    final data = AuctionDetailsData.fromJson(json);
    expect(data.mileage, '60000');
    expect(data.fuelType, 'hybrid');
    expect(data.transmission, 'manual');
    expect(data.toJson()['fuel_type'], 'hybrid');
  });

  test('falls back to nested values when product values are null', () {
    final json = fixture()
      ..addAll({'mileage': null, 'fuel_type': null, 'transmission': null});
    (json['auction'] as Map<String, dynamic>).addAll({
      'kilometers': '60000',
      'fuel_type': 'hybrid',
      'transmission': 'manual',
    });
    final data = AuctionDetailsData.fromJson(json);
    expect(data.mileage, '60000');
    expect(data.fuelType, 'hybrid');
    expect(data.transmission, 'manual');
  });

  test('missing vehicle details remain nullable', () {
    final data = AuctionDetailsData.fromJson(fixture());
    expect(data.mileage, isNull);
    expect(data.fuelType, isNull);
    expect(data.transmission, isNull);
  });
}
