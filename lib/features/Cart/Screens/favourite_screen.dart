import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/features/Cart/Providers/favourite_provider.dart';

import '../../../core/theme/app_colors.dart';
import '../widgets/cart_tile.dart';
import '../widgets/favourite_tile.dart';

class FavouriteScreen extends HookConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final favourite = ref.watch(favouriteProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Wish List",style: TextStyle(color: AppColors.white),),),
      body:Column(
        children: [

          Expanded(
            child:  favourite.isEmpty?Center(child: Text("No Items to show"),):ListView.builder(
              itemCount: favourite.length,
              itemBuilder: (context, index) {

                final item = favourite[index];

                return FavouriteTile(productId: item.id);

              },
            ),
          ),

          favourite.isEmpty?Container():SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                child: ElevatedButton(onPressed: (){
                  ref.read(favouriteProvider.notifier).clearFavourites();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("All items cleared from cart!"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }, child: Text("Clear")),
              ))
        ],
      ) ,
    );
  }
}
