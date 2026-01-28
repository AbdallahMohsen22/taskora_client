import 'package:flutter_bloc/flutter_bloc.dart';

class CartItemModel {
  final int? id;
  final String title;
  final String price;
  final String? image;

  CartItemModel({
    this.id,
    required this.title,
    required this.price,
    this.image,
  });

  String get uniqueKey => "${id ?? ''}_$title";

  double get priceValue => double.tryParse(price) ?? 0.0;
}

class CartState {
  final Map<String, CartItemModel> items;
  final Map<String, int> quantities;

  CartState({
    this.items = const {},
    this.quantities = const {},
  });

  int get totalItems => quantities.values.fold(0, (sum, q) => sum + q);

  double get totalPrice {
    double total = 0;
    items.forEach((key, item) {
      final quantity = quantities[key] ?? 0;
      total += item.priceValue * quantity;
    });
    return total;
  }

  CartState copyWith({
    Map<String, CartItemModel>? items,
    Map<String, int>? quantities,
  }) {
    return CartState(
      items: items ?? this.items,
      quantities: quantities ?? this.quantities,
    );
  }
}

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState());

  void addItem(CartItemModel item) {
    final newItems = Map<String, CartItemModel>.from(state.items);
    final newQuantities = Map<String, int>.from(state.quantities);

    final key = item.uniqueKey;
    newItems[key] = item;
    newQuantities[key] = (newQuantities[key] ?? 0) + 1;

    emit(state.copyWith(items: newItems, quantities: newQuantities));
  }

  void removeItem(String key) {
    final newQuantities = Map<String, int>.from(state.quantities);
    if (!newQuantities.containsKey(key)) return;

    if (newQuantities[key]! > 1) {
      newQuantities[key] = newQuantities[key]! - 1;
    } else {
      newQuantities.remove(key);
      final newItems = Map<String, CartItemModel>.from(state.items);
      newItems.remove(key);
      emit(state.copyWith(items: newItems, quantities: newQuantities));
      return;
    }

    emit(state.copyWith(quantities: newQuantities));
  }

  void clearCart() {
    emit(CartState());
  }
}
