import 'dart:convert';
import 'package:product_seller/data/models/cart_item_model.dart';
import 'package:product_seller/domain/entities/cart_item.dart';
import 'package:shared_preferences/shared_preferences.dart';
class CartLocalDataSource {
  static const _cartKey = 'cart_items';

  Future<void> addToCart(CartItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getCartItems();
    final index = items.indexWhere((e) => e.product.id == item.product.id);

    if (index >= 0) {
      items[index] = items[index].copyWith(quantity: items[index].quantity + item.quantity);
    } else {
      items.add(item);
    }

    final jsonList = items.map((e) => CartItemModel(product: e.product, quantity: e.quantity).toJson()).toList();
    prefs.setString(_cartKey, jsonEncode(jsonList));
  }

  Future<List<CartItem>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_cartKey);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((e) => CartItemModel.fromJson(e)).toList();
  }

  Future<void> removeFromCart(CartItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getCartItems();
    items.removeWhere((e) => e.product.id == item.product.id);
    final jsonList = items.map((e) => CartItemModel(product: e.product, quantity: e.quantity).toJson()).toList();
    prefs.setString(_cartKey, jsonEncode(jsonList));
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_cartKey);
  }
}
