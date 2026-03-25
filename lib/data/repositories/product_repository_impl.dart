import 'package:dio/dio.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/products_model.dart';
import '../sources/remote/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final models = await remoteDataSource.getAllProducts();
    return models.map((model) => model).toList();
  }

}
