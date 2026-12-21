import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/features/Cart/widgets/qtyselector_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../Providers/cart_provider.dart';

class CartTile extends HookConsumerWidget {
  final int productId;

  const CartTile({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final cartItem = cart.firstWhere((item) => item.product.id == productId);

    return Padding(
      padding: const EdgeInsets.all(5),
      child: Card(
        child: Row(
          children: [
            SizedBox(
              height: 70,
              width: 80,
              child: Image.network(
                cartItem.product.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                        size: 30,
                      ),
                    ),
                  );
                },
              )
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10),
                  Tooltip(
                    message: cartItem.product.title,
                    child: Text(
                      cartItem.product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Text("Qty: "),
                      QtySelectorScreen(
                        productId: cartItem.product.id,
                        initialQty: cartItem.qty,
                        onChanged: (newQty) {
                          ref
                              .read(cartProvider.notifier)
                              .update(cartItem.product, newQty);
                        },
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Gap(10),
                      Text(
                        "\$${(cartItem.product.price * cartItem.qty).toStringAsFixed(2)}",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 15,

                        ),
                      ),
                      IconButton(onPressed: (){
                        ref.read(cartProvider.notifier).remove(cartItem.product);
                      }, icon: Icon(Icons.delete,color: AppColors.black))
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}