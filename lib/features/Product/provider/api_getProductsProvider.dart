import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../api/api_client.dart';
import '../../../api/api_url.dart';
import '../model/product_model.dart';


final getProductsProvider=FutureProvider<List<Product>>((ref) async{

  final api=ref.watch(apiClient);

  final data=await api.getData(BaseUrl().getUrl);

  return data.map((e)=>Product.fromJson(e)).toList();


});