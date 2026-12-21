import 'package:hooks_riverpod/legacy.dart';
import 'package:minimart/core/storage/local_storage.dart';
import 'package:minimart/core/storage/localstorage_provider.dart';
import '../../Product/model/product_model.dart';
import '../Models/cart_model.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
final LocalStorage storage;
  CartNotifier(this.storage) : super([]){
    loadCart();
  }

  Future<void> loadCart() async{
      final savedCart=await storage.loadCart();
      state=savedCart;

  }
Future<void> saveCart() async{
  await storage.saveCart(state);


}

  /// ADD PRODUCT
  void add(Product product, {int qty = 1}) {

    final index = state.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      state = [...state, CartItem(product: product, qty: qty)];
    } else {
      state[index].qty += qty;
      state = [...state];
    }
    saveCart();
  }

  /// UPDATE QUANTITY
  void update(Product product, int newQty) {
    final index = state.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      state = [...state, CartItem(product: product, qty: newQty)];
    } else {
      state[index].qty = newQty;
      state = [...state];
    }
    saveCart();

  }

  /// REMOVE PRODUCT
  void remove(Product product) {

    state = state
        .where((item) => item.product.id != product.id)
        .toList();

    saveCart();

  }

  /// CLEAR CART
  void clearCart() {
    state=[];
    saveCart();

  }

  /// TOTAL PRICE
  double get totalPrice {
    return state.fold(
      0,
          (sum, item) => sum + item.totalPrice,
    );
  }

  /// TOTAL ITEMS
  int get totalItems {
    return state.fold(
      0,
          (sum, item) => sum + item.qty,
    );
  }

}
final cartProvider=StateNotifierProvider<CartNotifier,List<CartItem>>((ref){
  final storage=ref.watch(localStorageProvider);
   return CartNotifier(storage);
});