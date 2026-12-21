import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'local_storage.dart';

final localStorageProvider=Provider<LocalStorage>((ref){
      return LocalStorage();
});