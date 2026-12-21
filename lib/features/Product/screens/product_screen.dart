import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/features/Product/screens/selected_product.dart';

import '../../onBoard/Provider/category_selected_provider.dart';
import '../provider/api_getProductsProvider.dart';
import '../widgets/product_tile.dart';

class ProductScreen extends HookConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final productsAsync=ref.watch(getProductsProvider);
    final selectedTitle = ref.watch(selectedProductProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
    return Scaffold(
      body:    productsAsync.when(
        data: (products){

      if (products.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                "No products available",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        );
      }
      // final filteredProducts = selectedTitle == null
      //     ? products
      //     : products.where((p) => p.title == selectedTitle).toList();
      final filteredProducts = products.where((product) {
        final matchesSearch = selectedTitle == null ||
            product.title.toLowerCase().contains(selectedTitle.toLowerCase());

        final matchesCategory = selectedCategory == null ||
            product.category == selectedCategory;

        return matchesSearch && matchesCategory;
      }).toList();
      return GridView.builder(
        cacheExtent: 500,
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.7,
        ),
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return ProductTile(product: product);

        },
      );


    },
    error: (e,_)=>Center(child: Text("Error : $e")),
    loading: ()=>Center(child: CircularProgressIndicator()
    )),
    );
  }
}
