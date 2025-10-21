import 'package:taskora/features/main/home/data/models/categories_response_model.dart';


class AuthArgs {
  final String email;
  final bool? fromLogin;
  final String? otp;

  AuthArgs({required this.email, this.fromLogin,this.otp,});
}

class CategoriesArguments {
  final CategoryItem category;

  CategoriesArguments({required this.category,});
}

