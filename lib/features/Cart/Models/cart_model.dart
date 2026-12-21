

import '../../Product/model/product_model.dart';

class CartItem {
  final Product product;
  int qty;

  CartItem({
    required this.product,
    this.qty = 1,
  });

  double get totalPrice => product.price * qty;

  Map<String, dynamic> toJson() {
    return {
      "product": product.toJson(),
      "quantity": qty,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    product: Product.fromJson(json["product"]),
    qty: json["quantity"],
  );
}