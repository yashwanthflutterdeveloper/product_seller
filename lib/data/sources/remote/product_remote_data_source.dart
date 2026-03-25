import 'package:dio/dio.dart';
import 'package:product_seller/data/models/products_model.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  Future<List<ProductModel>> getAllProducts() async {
    final response = await dio.get('https://fakestoreapi.com/products');

    if (response.statusCode == 200) {
      return (response.data as List)
          .map((item) => ProductModel.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
