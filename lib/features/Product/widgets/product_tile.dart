import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/core/theme/app_colors.dart';
import 'package:minimart/features/Cart/Providers/favourite_provider.dart';
import 'package:minimart/features/Product/screens/product_detailed_screen.dart';
import 'package:minimart/features/Product/widgets/quantity_selector.dart';

import '../../Cart/Providers/cart_provider.dart';
import '../model/product_model.dart';

class ProductTile extends HookConsumerWidget {
  final Product product;
  const ProductTile({super.key,required this.product});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final favourites = ref.watch(favouriteProvider);
    final isFavourite=favourites.any((item)=>item.id==product.id);


    return InkWell(
      onTap: (){
       Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetailedScreen(product: product,)));
      },
      child: Card(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(
                  isFavourite ? Icons.favorite : Icons.favorite_outline,
                  color: isFavourite ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  ref.read(favouriteProvider.notifier).toggleFavourite(product);
                },
              ),),
            Expanded(child:
            CachedNetworkImage(
              imageUrl: product.image,
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  Center(child: CircularProgressIndicator(value: downloadProgress.progress)),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),


            ),

            Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis,style:
                TextStyle(color:Theme.of(context).colorScheme.primary,fontWeight: FontWeight.bold),)
            ) ,
           // Text("Rating :${product.rating.rate}", style: TextStyle(color:AppColors.black),),
           // Gap(5),
            Text("\$${product.price}", style: TextStyle(color:AppColors.black,fontWeight: FontWeight.bold),),
            Gap(5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[ RatingBar.icon(
                Icons.star_rounded,
                initialRating: product.rating.rate,
                itemSize: 18,
                color: AppColors.black,
                allowHalfRating: false,
                onRatingUpdate: null, // ⭐ that's it!
              ),
                Text("(${product.rating.count})", style: TextStyle(color:AppColors.black),),
              ]
            ),


            Padding(
              padding: const EdgeInsets.only(top: 5,bottom: 10),
              child: SizedBox(
                  width: 100,
                  height: 50,
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetailedScreen(product: product,)));

                  }, child: Text("Add to Cart"))),
            )
          ],
        ),
      ),
    );
  }
}
