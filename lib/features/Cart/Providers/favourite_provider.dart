import 'package:hooks_riverpod/legacy.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/storage/localstorage_provider.dart';
import '../../Product/model/product_model.dart';

class FavouriteNotifier  extends StateNotifier<List<Product>>{
  final LocalStorage storage;
  FavouriteNotifier(this.storage) : super([]){
    loadFavourite();
  }
  Future<void> loadFavourite() async{
    final savedFav=await storage.loadFavourites();
    state=savedFav;

  }
  Future<void> saveFavourite() async{
    await storage.saveFavourites(state);


  }

  void toggleFavourite(Product product) {

    final exists = state.any((item) => item.id == product.id);

    if (exists) {
      state = state.where((item)=>item.id!=product.id).toList();
    } else {

      state = [...state,product];
    }
    saveFavourite();
  }

  void removeFavourite(int productId){
    state= state.where((item)=>item.id != productId).toList();
    saveFavourite();
  }

  void clearFavourites(){
    state=[];
    saveFavourite();
  }

}
final favouriteProvider=StateNotifierProvider<FavouriteNotifier,List<Product>>((ref){
  final storage=ref.watch(localStorageProvider);
  return FavouriteNotifier(storage);
});