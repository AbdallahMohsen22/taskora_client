import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/booking/data/models/get_branches_response_model.dart';
import 'package:taskora/features/main/orders/data/models/create_order_request_model.dart';
import 'package:taskora/features/main/orders/data/models/create_order_response_model.dart';
import 'package:taskora/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';

class OrdersRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<GetAllOrdersResponseModel> getAllOrders({int? page}) async {
    return _apiClient.getAllOrders(page: page);
  }

  Future<CreateOrderResponseModel> createOrder(
    CreateOrderRequestModel createOrderRequestModel,
  ) async {
    return _apiClient.createOrder(createOrderRequestModel);
  }

  Future<OrderDetailsResponseModel> getOrderDetails(int orderId) async {
    return _apiClient.orderDetails(orderId);
  }

  Future<GetBranchesResponseModel> getBranches() async {
    return _apiClient.getBranches();
  }
}
