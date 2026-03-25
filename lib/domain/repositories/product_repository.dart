

import 'package:product_seller/domain/entities/product.dart';

import '../../data/models/products_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getAllProducts();
}
