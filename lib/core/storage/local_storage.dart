import 'dart:convert';

import 'package:minimart/features/Product/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/Cart/Models/cart_model.dart';

class LocalStorage {
  static const String cartKey = 'cart_items';
  static const String favouriteKey = 'favourite_items';

  Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();

    final data = cart.map((item) => item.toJson()).toList();

    await prefs.setString(cartKey, jsonEncode(data));
  }
  Future<List<CartItem>> loadCart() async {

    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(cartKey);
    print("SAVED CART DATA: $data");

    if (data == null) return [];

    final decoded = jsonDecode(data) as List;

    return decoded
        .map((item) => CartItem.fromJson(item))
        .toList();
  }

  Future<void> saveFavourites(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();

    final data = products.map((item) => item.toJson()).toList();

    await prefs.setString(favouriteKey, jsonEncode(data));
  }

  Future<List<Product>> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(favouriteKey);

    if (data == null) return [];

    final decoded = jsonDecode(data) as List;

    return decoded
        .map((item) => Product.fromJson(item))
        .toList();
  }



}