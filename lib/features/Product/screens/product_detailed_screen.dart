import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/features/Product/model/product_model.dart';

import '../../Cart/Providers/cart_provider.dart';
import '../widgets/quantity_selector.dart';

class ProductDetailedScreen extends HookConsumerWidget {
 final Product product;
  const ProductDetailedScreen({super.key,required this.product});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final quantity = ref.watch(quantityProvider(product.id));
    final quantityNotifier = ref.read(quantityProvider(product.id).notifier);
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Gap(40),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  fit: BoxFit.cover,
                ),
              ),


            ),

            Gap(40),

            Column(
              children: [
                Text(product.title,maxLines: 2,overflow: TextOverflow.ellipsis,style:
                TextStyle(color:  Theme.of(context).colorScheme.primary,
                    fontSize: 18,fontWeight: FontWeight.bold)

                ),

                Gap(10),


                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(product.description,style:TextStyle(color:Theme.of(context).colorScheme.surface,)),
                ),

              ],
            ),

            QuantitySelector(
              productId: product.id, // pass product id to selector
              maxQuantity: 25,
              onChanged: (value) {
                quantityNotifier.state = value;
              },
            ),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: ElevatedButton(
                  onPressed: () {
                   final cartNotifier = ref.read(cartProvider.notifier);
                   cartNotifier.update(product,quantity);
                  },

                  child: const Text("Add to Cart"),
                ),
              ),
            )



          ],

        ),
      ),
    );
  }
}
