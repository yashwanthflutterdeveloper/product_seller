import '../../data/models/products_model.dart';
import '../repositories/product_repository.dart';
import '../entities/product.dart';

class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<List<ProductModel>> call() {
    return repository.getAllProducts();
  }
}
