import 'package:flutter/material.dart';
import 'package:product_seller/presentation/blocs/cart_blocs.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/cart_item.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    return ListTile(
      leading: Image.network(item.product.image, width: 50, height: 50),
      title: Text(item.product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('\$${item.product.price.toStringAsFixed(2)}'),
      trailing: SizedBox(
        width: 120,
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                if (item.quantity > 1) {
                  cartProvider.updateQuantity(item.product, item.quantity - 1);
                }
              },
            ),
            Text(item.quantity.toString()),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                cartProvider.updateQuantity(item.product, item.quantity + 1);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                cartProvider.removeFromCart(item.product);
              },
            ),
          ],
        ),
      ),
    );
  }
}
