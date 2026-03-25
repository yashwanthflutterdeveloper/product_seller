import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../sources/local/cart_local_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl(this.localDataSource);

  @override
  Future<void> addToCart(CartItem item) async {
    await localDataSource.addToCart(item);
  }

  @override
  Future<List<CartItem>> getCartItems() async {
    return await localDataSource.getCartItems();
  }

  @override
  Future<void> removeFromCart(CartItem item) async {
    await localDataSource.removeFromCart(item);
  }

  @override
  Future<void> clearCart() async {
    await localDataSource.clearCart();
  }
}
