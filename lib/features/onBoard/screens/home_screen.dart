import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:minimart/features/Cart/Providers/favourite_provider.dart';
import 'package:minimart/features/Cart/Screens/cart_screen.dart';
import 'package:minimart/features/Cart/Screens/favourite_screen.dart';
import 'package:minimart/features/onBoard/widget/category_drawer.dart';

import '../../../core/network/no_internet_provider.dart';
import '../../../core/network/no_internet_widget.dart';
import '../../../core/theme/app_colors.dart';
import '../../Cart/Providers/cart_provider.dart';
import '../../Product/provider/api_getProductsProvider.dart';
import '../../Product/widgets/product_search.dart';
import '../../Product/screens/product_screen.dart';
import '../Provider/category_selected_provider.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final connectivityAsync = ref.watch(connectivityProvider);
    final productsAsync = ref.watch(getProductsProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
   final cartItems=ref.watch(cartProvider);
    final favourites=ref.watch(favouriteProvider);
    final totalItems=cartItems.fold<int>(0, (sum,item)=>sum+item.qty);
    final categories = productsAsync.when(
        data: (products) => products
            .map((product) => product.category)
            .toSet()
            .toList(),
        loading: () => <String>[],
        error: (error, stack) => <String>[],);


    return Scaffold(
      appBar: AppBar(
        //backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
        title: Text('Mini Mart',style: TextStyle(color:Theme.of(context).colorScheme.onPrimary,),),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu,color: AppColors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          Stack(
            children:[ IconButton(
              icon: const Icon(Icons.add_shopping_cart,color: AppColors.white,),
              tooltip: 'Cart',
              onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
              },
            ),

              Positioned(
                  top: 2,
                  child: Text(totalItems.toString(),style: TextStyle(
                      color: Theme.of(context).colorScheme.error,fontWeight: FontWeight.bold,fontSize: 18
                  ),))
            ],
          ),
          Stack(
            children: [IconButton(
              icon: const Icon(Icons.favorite,color: AppColors.white),
              tooltip: 'Favourites',
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>FavouriteScreen()));
              },
            ),

              Positioned(
                  top: 2,
                  child: Text(favourites.length.toString(),style: TextStyle(
                      color: Theme.of(context).colorScheme.error,fontWeight: FontWeight.bold,fontSize: 18
                  ),))
            ]
          ),
        ],
      ),
      drawer: Drawer(  backgroundColor: Colors.white,
        child: CategoryDrawer(category: categories, onCategorySelected: (category) {
          ref.read(selectedCategoryProvider.notifier).state=category;

        },),

      ),

      body:  connectivityAsync.when(
        data: (connectivityList) {
          if (connectivityList.contains(ConnectivityResult.none)) {
            return NoInternetWidget().noInternet();
          }
          return Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ProductSearchWidget(),
              ),
              Expanded(child: ProductScreen())


            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Text('Connectivity error: $error'),
        ),
      )
      ,
    );
  }
}
