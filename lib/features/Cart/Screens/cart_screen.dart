import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../Providers/cart_provider.dart';
import '../widgets/cart_tile.dart';

class CartScreen extends HookConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final cartNotifier = ref.watch(cartProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text("Cart Items",style: TextStyle(color: AppColors.white),),),
      body:Column(
        children: [

          Expanded(
            child:  cart.isEmpty?Center(child: Text("No Items to show"),):ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {

                final item = cart[index];

                return CartTile(productId: item.product.id);

              },
            ),
          ),
          Text(
            "Total: \$${cartNotifier.totalPrice.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                child: ElevatedButton(onPressed: (){
                  ref.read(cartProvider.notifier).clearCart();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("All items cleared from cart!"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }, child: Text("Checkout")),
              ))
        ],
      ) ,
    );
  }
}
