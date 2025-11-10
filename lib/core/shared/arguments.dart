import 'package:taskora/features/main/home/data/models/categories_response_model.dart';

class AuthArgs {

  AuthArgs({
    required this.email,
    this.fromLogin,
    this.otp,
  });
  final String email;
  final bool? fromLogin;
  final String? otp;
}

class CategoriesArguments {

  CategoriesArguments({
    required this.category,
  });
  final CategoryItem category;
}
