import '../../domain/entities/cart_item.dart';
import 'products_model.dart';

class CartItemModel extends CartItem {
  CartItemModel({
    required super.product,
    required super.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']).toEntity(),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': {
        'id': product.id,
        'title': product.title,
        'image': product.image,
        'price': product.price,
        'description': product.description,
      },
      'quantity': quantity,
    };
  }
}
