import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/features/Cart/Providers/favourite_provider.dart';

import '../../../core/theme/app_colors.dart';

class FavouriteTile extends HookConsumerWidget {
  final int productId;
  const FavouriteTile({super.key,required this.productId});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final favourite = ref.watch(favouriteProvider);
    final favouriteItem = favourite.firstWhere((item) => item.id == productId);
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Card(
        child: Row(
          children: [
            SizedBox(
              height: 70,
              width: 80,
              child:Image.network(
                favouriteItem.image,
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
              ),),


             const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10),
                  Tooltip(
                    message: favouriteItem.title,
                    child: Text(
                      favouriteItem.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14
                      ),
                    ),
                  ),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Gap(10),
                      Text(
                        "Price:${favouriteItem.price.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 15,

                        ),
                      ),
                      IconButton(onPressed: (){
                        ref.read(favouriteProvider.notifier).removeFavourite(favouriteItem.id);
                      }, icon: Icon(Icons.delete,color: AppColors.black,))
                    ],
                  ),



          ],
        ))])));


  }
}
