class RequestModel {
  RequestModel({
    required this.id,
    required this.location,
    required this.date,
    required this.time,
    required this.status,
    required this.totalPrice,
    required this.services,
  });

  final String id;
  final String location;
  final String date;
  final String time;
  final String status;
  final String totalPrice;
  final List<String> services;
}

List<RequestModel> requests = [];
